From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: Set shellPath up so that ash can be a login shell
Date: Tue, 16 Apr 2024 12:54:23 +0000
Message-ID: <296189.rc1567310267@nixpkgs.nixlore.dev>
In-Reply-To: <296189.rc1556116955@nixpkgs.nixlore.dev>
References: <296189@nixpkgs.nixlore.dev> <296189.rc1556116955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296189#discussion_r1567310267
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -159,6 +159,8 @@ stdenv.mkDerivation rec {
>  
>    doCheck = false; # tries to access the net
>  
> +  passthru.shellPath = "/bin/ash";

That's right! Thanks for linking these two.
