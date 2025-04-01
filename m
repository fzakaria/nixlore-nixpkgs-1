From: "hucancode" <hucancode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.6.6 -> 0.7.0
Date: Tue, 01 Apr 2025 01:02:42 +0000
Message-ID: <394608.rc2021967856@nixpkgs.nixlore.dev>
In-Reply-To: <394608.rc2021272132@nixpkgs.nixlore.dev>
References: <394608@nixpkgs.nixlore.dev> <394608.rc2021272132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394608#discussion_r2021967856
X-GitHub-Login: hucancode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
> @@ -1,62 +1,87 @@
> [...]
> -  versionCheckHook,
> +  rev ? "unknown",
> +  debug ? false,
> +  checks ? false,
>  }:
> -
> +let
> +  inherit (builtins) readFile elemAt;

Thanks for the comment. I fixed and force pushed, removed unused code
