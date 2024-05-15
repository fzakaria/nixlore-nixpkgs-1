From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: patch CVE-2011-4919
Date: Wed, 15 May 2024 14:51:32 +0000
Message-ID: <311845.rc1601796472@nixpkgs.nixlore.dev>
In-Reply-To: <311845.rc1601537006@nixpkgs.nixlore.dev>
References: <311845@nixpkgs.nixlore.dev> <311845.rc1601537006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311845#discussion_r1601796472
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpack/default.nix b/pkgs/tools/networking/mpack/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0k590z96509k96zxmhv72gkwhrlf55jkmyqlzi72m61r7axhhh97";
>    };
>  
> -  patches = [ ./build-fix.patch ./sendmail-via-execvp.diff ];
> +  patches = [ ./build-fix.patch ./sendmail-via-execvp.diff ./CVE-2011-4919.patch ];

This feels pedantic, especially for a security patch. I'm planning on revamping the package sometime this week (think nixfmt-rfc-style + a move to by-name).
