From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: patch CVE-2011-4919
Date: Wed, 15 May 2024 15:01:27 +0000
Message-ID: <311845.rc1601812170@nixpkgs.nixlore.dev>
In-Reply-To: <311845.rc1601537006@nixpkgs.nixlore.dev>
References: <311845@nixpkgs.nixlore.dev> <311845.rc1601537006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311845#discussion_r1601812170
X-GitHub-Login: amozeo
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

I apologize, I didn't mean to be pedantic. you can mark this as resolved.
