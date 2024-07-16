<#
.SYNOPSIS
For all of those times you want anything but an Integer.

.DESCRIPTION
This is the joking version of the convienience class 'UnInt', for those times that you accidently put the "n" into uints.
This class is literally a generic container that will allow it to contain anything that is not a Integer.

.EXAMPLE
PS > [UnInt]::new([int]1)
ERROR: EEK! IT'S AN INTEGER!!!!
#>
class UnInt {
    [System.Object] $Object
    [string] $TypeHeld
    
    UnInt([System.Object]$o) {
        if($o.GetType() -like "*int*"){
            if($o.GetType() -like "*uint*"){
                $this.Object = $o
            } else {
                throw "EEK! IT'S AN INTEGER!!!!"
            }
        }else {
            $this.Object = $o
        }
    }
}

<#
.SYNOPSIS
For all of those times you want anything but an Integer.

.DESCRIPTION
This is the joking version of the convienience class 'UnInt', for those times that you accidently put the "n" into uints.
This class is literally a generic container that will allow it to contain anything that is not a Integer.

.EXAMPLE
PS > [UnInt]::new([int]1)
ERROR: EEK! IT'S AN INTEGER!!!!

.NOTES
Inspired by the great Micah Shonyo (SaintSatan69)
#>
function ABOUT_UnInt {   
}

class UnIntConvert : System.Management.Automation.PSTypeConverter {
    [bool]
    CanConvertFrom([object]$value, [type]$targetType) {
        if($targetType -ne [UnInt]){
            if($targetType.FullName -like "*int*"){
                if($targetType.FullName -like "*uint*"){
                    return $true
                } else {
                    return $false
                }
            } else {
                return $true
            }
        }

        if($value.GetType() -like "*int*"){
            if($value.GetType() -like "*uint*"){
                return $true
            } else {
                return $false
            }
        } else {
            return $true
        }
    }

    [object]
    ConvertFrom([object]$value, [type]$targetType, [IFormatProvider]$format, [bool]$ignoreCase){
        if($targetType -eq [UnInt]){
            if($value.GetType() -like "*int*"){
                if($value.GetType() -like "*uint*"){
                    return [UnInt]::new($value)
                } else {
                    throw "EEK! IT'S AN INTEGER!!!!"
                    return $null
                }
            } else {
                return [UnInt]::new($value)
            } 
        } else {
            if($targetType.FullName -like "*int*"){
                if($targetType.FullName -like "*uint*"){
                    return [UnInt]::new($value)
                } else {
                    throw "EEK! IT'S AN INTEGER!!!!"
                    return $null
                }
            } else {
                return [UnInt]::new($value)
            }
        }
    }

    [bool]
    CanConvertTo([object]$value, [type]$targetType){
        return $this.CanConvertFrom($value, $targetType)
    }

    [object]
    ConvertTo([object]$value, [type]$targetType, [IFormatProvider]$format, [bool]$ignoreCase){
        return $this.ConvertFrom($value, $targetType, $format, $ignoreCase)
    }
}

$ttn = [UnInt].FullName
$tc = [UnIntConvert]
Get-TypeData -TypeName $ttn | Remove-TypeData
Update-TypeData -TypeName $ttn -TypeConverter $tc