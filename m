From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: 0.5.5 -> 0.6.1
Date: Sun, 28 Jul 2024 08:30:16 +0000
Message-ID: <330456.rc1694177446@nixpkgs.nixlore.dev>
In-Reply-To: <330456.rc1694161243@nixpkgs.nixlore.dev>
References: <330456@nixpkgs.nixlore.dev> <330456.rc1694161243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330456#discussion_r1694177446
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -1,23 +1,24 @@
> [...]
> -  version = "0.5.5";
> +  version = "0.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "c3lang";
>      repo = "c3c";
> -    rev = "refs/tags/${finalAttrs.version}";
> +    rev = "v${finalAttrs.version}";

oh, i didn't know that can cause an issue, thx
