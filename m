From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Sat, 28 Dec 2024 19:59:47 +0000
Message-ID: <368911.c2564419565@nixpkgs.nixlore.dev>
In-Reply-To: <368911@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#issuecomment-2564419565
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ nix run .#exiftool -- -ver -v
ExifTool version 13.10
Perl version 5.040000 (-C0)
Platform: linux
Optional libraries:
  Archive::Zip                 1.68
  Compress::Zlib               2.206
  Digest::MD5                  2.58_01
  Digest::SHA                  6.04
  IO::Compress::Bzip2          2.206
  Time::Piece                  1.3401_01
  Time::Local                  1.35
  Unicode::LineBreak           2019.001
  Compress::Raw::Lzma          2.206
  IO::Compress::RawDeflate     2.206
  IO::Uncompress::RawInflate   2.206
  IO::Compress::Brotli         0.019
  IO::Uncompress::Brotli       0.019
```
