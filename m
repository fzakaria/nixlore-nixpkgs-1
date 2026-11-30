From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rawtherapee: cannot open DNG files
Date: Mon, 30 Nov 2026 14:35:13 +0000
Message-ID: <423413.c7281609009@nixpkgs.nixlore.dev>
In-Reply-To: <423413@nixpkgs.nixlore.dev>
References: <423413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423413#issuecomment-7281609009
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    nix run nixpkgs#exiftool <FILE>.dng
    ExifTool Version Number         : 13.59
    File Name                       : <FILE>.dng
    Directory                       : .
    File Size                       : 14 MB
    File Modification Date/Time     : <MODIFICATION_DATE>
    File Access Date/Time           : <ACCESS_DATE>
    File Inode Change Date/Time     : <INODE_CHANGE_DATE>
    File Permissions                : -rw-rw-r--
    File Type                       : DNG
    File Type Extension             : dng
    MIME Type                       : image/x-adobe-dng
    Exif Byte Order                 : Little-endian (Intel, II)
    Image Width                     : 4000
    Image Height                    : 3000
    Bits Per Sample                 : 16 16 16
    Compression                     : JPEG XL
    Photometric Interpretation      : Linear Raw
    Image Description               :
    Make                            : samsung
    Camera Model Name               : Galaxy S24 Ultra
    Preview JXL Start               : 2752624
    Orientation                     : Rotate 90 CW
    Samples Per Pixel               : 3
    Rows Per Strip                  : 3000
    Preview JXL Length              : 11493961
    X Resolution                    : 72
    Y Resolution                    : 72
    Planar Configuration            : Chunky
    Resolution Unit                 : inches
    Software                        : <FIRMWARE_VERSION>
    Modify Date                     : <DATE_TIME>
    Subfile Type                    : Reduced-resolution image
    Preview Image Start             : 2304
    Preview Image Length            : 2750320
    Copyright                       :
    Exposure Time                   : 23.5
    F Number                        : 1.7
    ISO                             : 1600
    Exif Version                    : 0221
    Date/Time Original              : <DATE_TIME>
    Offset Time                     : <TIME_ZONE>
    Offset Time Original            : <TIME_ZONE>
    Exposure Compensation           : +2
    Focal Length                    : 6.3 mm
    Sub Sec Time                    : <SUBSEC>
    Sub Sec Time Original           : <SUBSEC>
    Focal Length In 35mm Format     : 23 mm
    GPS Version ID                  : 2.2.0.0
    GPS Latitude Ref                : <REDACTED>
    GPS Longitude Ref               : <REDACTED>
    GPS Altitude Ref                : <REDACTED>
    TIFF-EP Standard ID             : 1.0.0.0
    DNG Version                     : 1.7.0.0
    DNG Backward Version            : 1.1.0.0
    Unique Camera Model             : Galaxy S24 Ultra
    ...(color, calibration, levels, profile, opcodes and noise parameters unchanged)...
    Aperture                        : 1.7
    Image Size                      : 4000x3000
    Megapixels                      : 12.0
    Preview Image                   : (Binary data 2750320 bytes, use -b option to extract)
    Preview JXL                     : (Binary data 11493961 bytes, use -b option to extract)
    Scale Factor To 35 mm Equivalent: 3.7
    Shutter Speed                   : 23.5
    Date/Time Original              : <DATE_TIME_ZONE>
    Modify Date                     : <DATE_TIME_ZONE>
    GPS Altitude                    : <REDACTED>
    GPS Latitude                    : <REDACTED>
    GPS Longitude                   : <REDACTED>
    Circle Of Confusion             : 0.008 mm
    Field Of View                   : 76.1 deg
    Focal Length 35mm Equiv         : 6.3 mm (35 mm equivalent: 23.0 mm)
    GPS Position                    : <REDACTED>
    Hyperfocal Distance             : 2.84 m
    Light Value                     : -7.0
