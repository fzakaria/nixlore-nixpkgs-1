From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ImageExifTool: missing Brotli support
Date: Sun, 22 Dec 2024 18:48:33 +0000
Message-ID: <367350.c2558555380@nixpkgs.nixlore.dev>
In-Reply-To: <367350@nixpkgs.nixlore.dev>
References: <367350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367350#issuecomment-2558555380
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth mentioning that ExifTool has a bunch of other optional dependencies that also don't seem to be installed.
```
$ exiftool -ver -v
ExifTool version 13.00
Perl version 5.040000 (-C0)
Platform: linux
Optional libraries:
  Archive::Zip                 (not installed)
  Compress::Zlib               2.212
  Digest::MD5                  2.58_01
  Digest::SHA                  6.04
  IO::Compress::Bzip2          2.212
  Time::Piece                  1.3401_01
  Time::Local                  1.35
  Unicode::LineBreak           (not installed)
  Compress::Raw::Lzma          (not installed)
  IO::Compress::RawDeflate     2.212
  IO::Uncompress::RawInflate   2.212
  IO::Compress::Brotli         (not installed)
  IO::Uncompress::Brotli       (not installed)
```
Please add these as well.
