#Requires AutoHotkey v2.0
#SingleInstance Force

global isBusy := false

; ==============================================================================
; Home: IHB বাদে (MASON / ENGINEER / CONTRACTOR / RETAILER / DEALER) স্মার্ট ফিল
; NAME -> PH NO. -> PROFESSION (Tab) -> LOCATION -> BLOCK -> Associate Dealer -> Associate Retailer
; ==============================================================================
Home::
{
    global isBusy
    if (isBusy)
        return

    rawText := A_Clipboard
    if (Trim(rawText) = "") {
        MsgBox "ক্লিপবোর্ডে কোনো ডেটা নেই! আগে মেসেজটি কপি করুন।"
        return
    }

    if IsPureIHB(rawText) {
        MsgBox "এটি IHB মেসেজ। IHB ফর্মের জন্য Numpad 8 চাপুন।"
        return
    }

    isBusy := true

    ; ১. NAME
    val_Name := ExtractField(rawText, [
        "Mason Name", "MasonName",
        "Engineer Name", "EngineerName", "Eng Name", "EngName",
        "Contractor Name", "ContractorName",
        "Retailer Name", "RetailerName",
        "Dealer Name", "DealerName",
        "Name"
    ])
    PasteAndNext(val_Name)

    ; ২. PH NO.
    val_Ph := ExtractPhoneNumber(rawText)
    PasteAndNext(val_Ph)

    ; ৩. PROFESSION (ফাঁকা রেখে ট্যাব)
    Send "{Tab}"
    Sleep 25

    ; ৪. LOCATION
    val_Loc := ExtractField(rawText, [
        "Site Location", "SiteLocation",
        "IHB Location", "IHBLocation",
        "Location", "Address"
    ])
    PasteAndNext(val_Loc)

    ; ৫. BLOCK
    val_Block := ExtractField(rawText, [
        "IHB Block", "IHBBlock",
        "Block"
    ])
    PasteAndNext(val_Block)

    ; ৬. Associate Dealer
    val_Dealer := ExtractField(rawText, [
        "Associate Dealer Name", "AssociateDealerName",
        "Associate Dealer", "AssociateDealer"
    ])
    PasteAndNext(val_Dealer)

    ; ৭. Associate Retailer
    val_Retailer := ExtractField(rawText, [
        "Associate Retailer Name", "AssociateRetailerName",
        "Associate Retailer", "AssociateRetailer"
    ])
    if (val_Retailer != "") {
        A_Clipboard := val_Retailer
        ClipWait 0.2
        Send "^v"
        Sleep 30
    }

    A_Clipboard := ""
    Sleep 25
    PlayDoneSound()
    isBusy := false
}

; ==============================================================================
; Numpad 8: IHB ফুল SMS প্রসেস করে Google Form পূরণ করবে
; ==============================================================================
Numpad8::
{
    global isBusy
    if (isBusy)
        return

    rawText := A_Clipboard
    if (Trim(rawText) = "") {
        MsgBox "ক্লিপবোর্ডে কোনো ডেটা নেই! আগে WhatsApp থেকে মেসেজটি কপি করুন।"
        return
    }

    isBusy := true

    ; ১. NAME
    PasteAndNext(ExtractField(rawText, ["IHB Name", "IHBName", "Consumer Name", "ConsumerName", "Name"]))

    ; ২. PH NO.
    PasteAndNext(ExtractField(rawText, ["IHB Contact No", "IHBContactNo", "IHB No", "IHBNo", "Contact No", "ContactNo", "Ph No", "PhNo"]))

    ; ৩. PROFESSION
    PasteAndNext(ExtractField(rawText, ["IHB Profession", "IHBProfession", "Consumer Profession", "ConsumerProfession", "Profession"]))

    ; ৪. LOCATION
    PasteAndNext(ExtractField(rawText, ["IHB Location", "IHBLocation", "Site Location", "SiteLocation", "Location"]))

    ; ৫. BLOCK
    PasteAndNext(ExtractField(rawText, ["IHB Block", "IHBBlock", "Block"]))

    ; ৬. Associate Dealer
    PasteAndNext(ExtractField(rawText, ["Associate Dealer Name", "AssociateDealerName", "Associate Dealer", "AssociateDealer"]))

    ; ৭. Associate Retailer
    PasteAndNext(ExtractField(rawText, ["Associate Retailer Name", "AssociateRetailerName", "Associate Retailer", "AssociateRetailer"]))

    ; ৮. Construction Type
    PasteAndNext(ExtractField(rawText, ["Construction Type", "ConstructionType"]))

    ; ৯. Construction Area
    PasteAndNext(ExtractField(rawText, ["Construction Area", "ConstructionArea", "Area"]))

    ; ১০. Mason Name
    PasteAndNext(ExtractField(rawText, ["Associate Mason Name", "AssociateMasonName", "Mason Name", "MasonName"]))

    ; ১১. Mason Contact No
    PasteAndNext(ExtractField(rawText, ["Associate Mason No", "AssociateMasonNo", "Mason Contact No", "MasonContactNo", "Mason No", "MasonNo"]))

    ; ১২. Engineer Name
    PasteAndNext(ExtractField(rawText, ["Associate Eng Name", "AssociateEngName", "Engineer Name", "EngineerName", "Eng Name", "EngName"]))

    ; ১৩. Engineer Contact No
    PasteAndNext(ExtractField(rawText, ["Associate Eng No", "AssociateEngNo", "Engineer Contact No", "EngineerContactNo", "Eng No", "EngNo"]))

    ; ১৪. Construction Status
    PasteAndNext(ExtractField(rawText, ["Construction Status", "ConstructionStatus", "Contruction Status", "ContructionStatus", "Work Position", "WorkPosition", "Site Status", "SiteStatus"]))

    ; ১৫. Total Steel Requirment in MT
    PasteAndNext(ExtractField(rawText, ["Total Steel Requirment in MT", "Total Steel Requirement in MT", "Total Steel Requirment", "Total Steel Requirement", "Total Steel Required", "TotalSteelRequirmentinMT", "TotalSteelRequirementinMT", "TotalSteelRequirment", "TotalSteelRequirement", "TMT Required at site", "TMTRequiredatsite"]))

    ; ১৬. Current Brand
    PasteAndNext(ExtractField(rawText, ["Current Brand", "CurrentBrand", "Existing Brand", "ExistingBrand", "Brand Used", "BrandUsed"]))

    ; ১৭. Site Convert
    PasteAndNext(ExtractField(rawText, ["Site Convert (Yes/No)", "Site Convert", "SiteConvert"]))

    ; ১৮. Steel Lifting in MT
    PasteAndNext(ExtractField(rawText, ["Steel Lifting in MT", "SteelLiftinginMT", "ELEGANT TMTConsumed", "ELEGANT TMT Consumed", "ELEGANTTMT Consumed", "TMT Consumed", "TMTConsumed"]))

    ; ১৯. Further Steel Required in MT
    val_Further := ExtractField(rawText, ["Further Steel Required in MT", "FurtherSteelRequiredinMT", "Further Steel Required", "FurtherSteelRequired"])
    if RegExMatch(val_Further, "i)^-?\s*mt$")
        val_Further := ""
    PasteAndNext(val_Further)

    ; ২০. Lifting From
    PasteAndNext(ExtractField(rawText, ["Lifting From", "LiftingFrom"]))

    ; ২১. Lifting From Authorise Dealer
    PasteAndNext(ExtractField(rawText, ["Lifting From Authorise Dealer", "Lifting From Authorize Dealer", "LiftingFromAuthoriseDealer", "LiftingFromAuthorizeDealer"]))

    ; ২২. Lifting From Authorize Retailer
    PasteAndNext(ExtractField(rawText, ["Lifting From Authorize Retailer", "Lifting From Authorise Retailer", "LiftingFromAuthorizeRetailer", "LiftingFromAuthoriseRetailer"]))

    ; ২৩. Others Brand Unauthorized Counter
    val_Others := ExtractField(rawText, ["Others Brand Unauthorised Counter", "Others Brand Unauthorized Counter", "OthersBrandUnauthorisedCounter", "OthersBrandUnauthorizedCounter"])
    PasteAndNext(val_Others)

    ; ২৪. DEALER (ফাঁকা রেখে ট্যাব)
    Send "{Tab}"
    Sleep 25

    ; ২৫. RETAILER (ফাঁকা রেখে ট্যাব)
    Send "{Tab}"
    Sleep 25

    ; ২৬. Dealer Name
    PasteAndNext(ExtractField(rawText, ["Dealer Name", "DealerName"]))

    ; ২৭. Retailer Name
    PasteAndNext(ExtractField(rawText, ["Retailer Name", "RetailerName"]))

    ; ২৮. Remarks (এক বা একাধিক লাইন ধরবে)
    val_Remarks := ExtractRemarks(rawText)
    if (val_Remarks != "") {
        Sleep 60
        A_Clipboard := val_Remarks
        ClipWait 0.3
        Send "^v"
        Sleep 40
    }

    A_Clipboard := ""
    Sleep 25
    PlayDoneSound()
    isBusy := false
}

; ==============================================================================
; F9: ফুল রিসেট — ক্লিপবোর্ড ও ডেটা রিসেট করে ডিপ সাউন্ড দেবে এবং পেজ রিলোড করবে
; ==============================================================================
F9::
{
    global isBusy
    isBusy := false
    A_Clipboard := ""
    PlayResetSound()
    Sleep 150
    Send "^r"
}

; ==============================================================================
; হেল্পার ফাংশনসমূহ
; ==============================================================================
ExtractRemarks(text) {
    lines := StrSplit(text, "`n", "`r")
    found := false
    result := ""

    for idx, line in lines {
        cleanLine := RegExReplace(line, "[\x00-\x1F\x7F]", " ")
        cleanLine := RegExReplace(cleanLine, "[ \t]+", " ")
        cleanLine := Trim(cleanLine)
        if (cleanLine = "")
            continue

        if !found {
            if RegExMatch(cleanLine, "i)^[\s\*\-•]*Remarks\b[\*\s:\-–—]*(.*)$", &m) {
                firstPart := Trim(RegExReplace(m[1], "^[\*:\-–—\s]+", ""))
                if (firstPart != "" && firstPart != "-" && firstPart != "–" && firstPart != "—")
                    result := firstPart
                found := true
            }
        } else {
            ; নতুন কোনো ফিল্ড লেবেল শুরু হলে Remarks সংগ্রহ বন্ধ করবে
            if RegExMatch(cleanLine, "i)^[\s\*\-•]*(Mason|Engineer|Eng|Contractor|Retailer|Dealer|IHB|Consumer|Construction|Site|Total|Current|Existing|Steel|Further|Lifting|Others|Status|Location|Block|Area|Profession|Name|Contact|Ph|Phone|Mobile)\b")
                break
            if (result != "")
                result .= " " . cleanLine
            else
                result := cleanLine
        }
    }

    return Trim(result)
}

ExtractPhoneNumber(text) {
    lines := StrSplit(text, "`n", "`r")
    for idx, line in lines {
        cleanLine := RegExReplace(line, "[\x00-\x1F\x7F]", " ")
        cleanLine := Trim(cleanLine)
        if (cleanLine = "")
            continue

        if RegExMatch(cleanLine, "(?<!\d)(\+?\d[\d\s\-]{6,14}\d)(?!\d)", &m) {
            numOnly := RegExReplace(m[1], "[^\d+]", "")
            digitsOnly := RegExReplace(numOnly, "\D", "")
            if (StrLen(digitsOnly) >= 7 && StrLen(digitsOnly) <= 15)
                return numOnly
        }
    }
    return ""
}

PlayDoneSound() {
    try SoundBeep 880, 180
    try SoundPlay "*64"
}

PlayResetSound() {
    try SoundBeep 180, 260
    try SoundPlay "*16"
}

IsPureIHB(text) {
    hasIHB := (ExtractField(text, ["IHB Name", "IHBName", "Consumer Name", "ConsumerName", "IHB Contact No", "IHBContactNo"]) != "")
    hasNonIHB := (ExtractField(text, ["Mason Name", "MasonName", "Engineer Name", "EngineerName", "Eng Name", "EngName", "Contractor Name", "ContractorName", "Retailer Name", "RetailerName", "Dealer Name", "DealerName", "Dealer No", "DealerNo", "Retailer No", "RetailerNo"]) != "")
    return (hasIHB && !hasNonIHB)
}

PasteAndNext(textVal) {
    if (textVal != "") {
        A_Clipboard := textVal
        ClipWait 0.2
        Send "^v"
        Sleep 25
    }
    Send "{Tab}"
    Sleep 25
}

NormalizeLoose(str) {
    s := RegExReplace(str, "\s*\([^)]*\)", "")
    s := RegExReplace(s, "[^A-Za-z0-9]", "")
    return StrLower(s)
}

ExtractField(text, keys) {
    allKeys := [
        "IHB Name", "IHBName", "Consumer Name", "ConsumerName", "Name",
        "IHB Contact No", "IHBContactNo", "IHB No", "IHBNo", "Contact No", "ContactNo", "Ph No", "PhNo",
        "IHB Profession", "IHBProfession", "Consumer Profession", "ConsumerProfession", "Profession",
        "IHB Location", "IHBLocation", "Site Location", "SiteLocation", "Location", "Address",
        "IHB Block", "IHBBlock", "Block",
        "Associate Dealer Name", "AssociateDealerName", "Associate Dealer", "AssociateDealer",
        "Associate Retailer Name", "AssociateRetailerName", "Associate Retailer", "AssociateRetailer",
        "Construction Type", "ConstructionType",
        "Construction Area", "ConstructionArea", "Area",
        "Associate Mason Name", "AssociateMasonName", "Mason Name", "MasonName",
        "Associate Mason No", "AssociateMasonNo", "Mason Contact No", "MasonContactNo", "Mason No", "MasonNo",
        "Associate Eng Name", "AssociateEngName", "Engineer Name", "EngineerName", "Eng Name", "EngName",
        "Associate Eng No", "AssociateEngNo", "Engineer Contact No", "EngineerContactNo", "Eng No", "EngNo",
        "Construction Status", "ConstructionStatus", "Contruction Status", "ContructionStatus", "Work Position", "WorkPosition", "Site Status", "SiteStatus",
        "Total Steel Requirment in MT", "Total Steel Requirement in MT", "Total Steel Requirment", "Total Steel Requirement", "Total Steel Required", "TotalSteelRequirmentinMT", "TotalSteelRequirementinMT", "TotalSteelRequirment", "TotalSteelRequirement", "TMT Required at site", "TMTRequiredatsite",
        "Current Brand", "CurrentBrand", "Existing Brand", "ExistingBrand", "Brand Used", "BrandUsed",
        "Site Convert (Yes/No)", "Site Convert", "SiteConvert",
        "Steel Lifting in MT", "SteelLiftinginMT", "ELEGANT TMTConsumed", "ELEGANT TMT Consumed", "ELEGANTTMT Consumed", "TMT Consumed", "TMTConsumed",
        "Further Steel Required in MT", "FurtherSteelRequiredinMT", "Further Steel Required", "FurtherSteelRequired",
        "Lifting From Authorise Dealer", "Lifting From Authorize Dealer", "LiftingFromAuthoriseDealer", "LiftingFromAuthorizeDealer",
        "Lifting From Authorize Retailer", "Lifting From Authorise Retailer", "LiftingFromAuthorizeRetailer", "LiftingFromAuthoriseRetailer",
        "Lifting From", "LiftingFrom",
        "Others Brand Unauthorised Counter", "Others Brand Unauthorized Counter", "OthersBrandUnauthorisedCounter", "OthersBrandUnauthorizedCounter",
        "Dealer Name", "DealerName",
        "Retailer Name", "RetailerName",
        "Remarks"
    ]

    lines := StrSplit(text, "`n", "`r")
    for idx, line in lines {
        cleanLine := RegExReplace(line, "[\x00-\x1F\x7F]", " ")
        cleanLine := RegExReplace(cleanLine, "[ \t]+", " ")
        cleanLine := Trim(cleanLine)
        if (cleanLine = "")
            continue

        for kIdx, key in keys {
            escKey := EscapeRegex(key)
            pattern := "i)^[\s\*\-•]*" . escKey . "(?:\s*\([^)]*\))?(?:\s*[:\-–—]+\s*|\s+|(?=\d|\-))(.*)$"
            if RegExMatch(cleanLine, pattern, &match) {
                val := Trim(match[1])
                val := RegExReplace(val, "^[:\-–—\s]+", "")

                for oIdx, otherKey in allKeys {
                    if (NormalizeLoose(otherKey) = NormalizeLoose(key))
                        continue
                    escOther := EscapeRegex(otherKey)
                    if RegExMatch(val, "i)\s*[\-–—]?\s*\b" . escOther . "\b.*$", &cutMatch) {
                        pos := cutMatch.Pos
                        if (pos > 1)
                            val := SubStr(val, 1, pos - 1)
                    }
                }

                val := RegExReplace(val, "[:\-–—\s]+$", "")
                val := Trim(val)
                if (val = "" || val = "-" || val = "–" || val = "—")
                    return ""
                return val
            }
        }
    }
    return ""
}

EscapeRegex(str) {
    return RegExReplace(str, "([\\\.\+\*\?\[\^\]\$\(\)\{\}\=\!\<\>\|\:\-])", "\$1")
}