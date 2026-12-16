@echo off
setlocal EnableDelayedExpansion

set count=1
set length=1
set charset=01234567890123456789012345678901234567890123456789012345678901234567890123456789
set letters=abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz

set domains=@assurmail.net @habenwir.com @sindhier.com @mail.hsmw.net @lerch.ovh @sindwir.com @six25.biz @1xp.fr @tshirtsavvy.com
set domains=!domains! @cpc.cx @0cd.cn @ves.ink @zx81.ovh @wishy.fr @blip.ovh @mynes.com @whatagarbage.com
set domains=!domains! @noreply.fr @hunnur.com @binich.com @pochtac.ru @super.lgbt @toolbox.ovh @bin-ich.com
set domains=!domains! @jetable.org @mailadresi.tk @dripzgaming.com @pixelgagnant.net @cool.fr.nf

set domain_count=0
for %%i in (!domains!) do set /a domain_count+=1

:loop
cls

set "RandomLetters="
for /l %%j in (1,1,%length%) do (
    set /a index=!random! %% 62
    for %%k in (!index!) do set "char=!letters:~%%k,1!"
    set "RandomLetters=!RandomLetters!!char!"
)

set "nums="
for /l %%j in (1,1,10) do (
    set /a index=!random! %% 62
    for %%k in (!index!) do set "char=!charset:~%%k,1!"
    set "nums=!nums!!char!"
)

set /a domain_index=!random! %% !domain_count!
set "domain="
for %%i in (!domains!) do (
    set /a domain_index-=1
    if !domain_index! equ 0 set "domain=%%i"
)

set "generated_email=!RandomLetters!!nums!!domain!"
<nul set /p "=!generated_email!" | clip