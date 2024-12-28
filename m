From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Sat, 28 Dec 2024 20:08:07 +0000
Message-ID: <368911.c2564426082@nixpkgs.nixlore.dev>
In-Reply-To: <368911@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#issuecomment-2564426082
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding perlPackages.IOCompressBrotli is a resolution to read metadata from Brotli-compressed files:

```console
$ nix run .#exiftool -- ~/tmp/exiftool/t/images/JXL2.jxl
ExifTool Version Number         : 13.10
File Name                       : JXL2.jxl
Directory                       : .
File Size                       : 395 bytes
File Modification Date/Time     : 2024:12:28 21:04:56+01:00
File Access Date/Time           : 2024:12:28 21:05:02+01:00
File Inode Change Date/Time     : 2024:12:28 21:04:56+01:00
File Permissions                : -rw-r--r--
File Type                       : JXL
File Type Extension             : jxl
MIME Type                       : image/jxl
Major Brand                     : JPEG XL Image (.JXL)
Minor Version                   : 0.0.0
Compatible Brands               : jxl
Exif Byte Order                 : Big-endian (Motorola, MM)
X Resolution                    : 72
Y Resolution                    : 72
Resolution Unit                 : inches
Artist                          : me
Y Cb Cr Positioning             : Centered
XMP Toolkit                     : Image::ExifTool 12.64
Subject                         : ExifTool test
Image Width                     : 200
Image Height                    : 130
Image Size                      : 200x130
Megapixels                      : 0.026
```
