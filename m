From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astyle: 3.1 -> 3.4.10
Date: Sun, 19 Nov 2023 12:58:36 +0000
Message-ID: <266927.rc1398395992@nixpkgs.nixlore.dev>
In-Reply-To: <266927.rc1398188934@nixpkgs.nixlore.dev>
References: <266927@nixpkgs.nixlore.dev> <266927.rc1398188934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266927#discussion_r1398395992
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/astyle/default.nix b/pkgs/development/tools/misc/astyle/default.nix
> @@ -2,25 +2,20 @@
> [...]
> -
>    nativeBuildInputs = [ cmake ];
>  
>    meta = with lib; {
>      description = "Source code indenter, formatter, and beautifier for C, C++, C# and Java";
>      homepage = "https://astyle.sourceforge.net/";
>      license = licenses.lgpl3;
> +    maintainers = with stdenv.lib.maintainers; [ carlossless ];

Thanks! Adjusted this.
