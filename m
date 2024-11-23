From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: avrlibc
Date: Sat, 23 Nov 2024 10:27:33 +0000
Message-ID: <357993.c2495430861@nixpkgs.nixlore.dev>
In-Reply-To: <357993@nixpkgs.nixlore.dev>
References: <357993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357993#issuecomment-2495430861
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd assume
```
          avr = with pkgs.pkgsCross.avr; [
            binutils
            gcc
            avrdude
            avrlibc
          ];

```
but I did not test.
