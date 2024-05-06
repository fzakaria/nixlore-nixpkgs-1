From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rst2pdf: Fix postInstall build
Date: Mon, 06 May 2024 03:24:11 +0000
Message-ID: <309438.rc1590500230@nixpkgs.nixlore.dev>
In-Reply-To: <309438.rc1590496251@nixpkgs.nixlore.dev>
References: <309438@nixpkgs.nixlore.dev> <309438.rc1590496251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309438#discussion_r1590500230
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rst2pdf/default.nix b/pkgs/development/python-modules/rst2pdf/default.nix
> @@ -63,7 +63,7 @@ buildPythonPackage rec {
>  
>    postInstall = ''
>      mkdir -p $man/share/man/man1/
> -    ${docutils}/bin/rst2man.py doc/rst2pdf.rst $man/share/man/man1/rst2pdf.1
> +    ${docutils}/bin/rst2man doc/rst2pdf.rst $man/share/man/man1/rst2pdf.1

Updated!
