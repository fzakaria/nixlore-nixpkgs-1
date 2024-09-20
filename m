From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Fri, 20 Sep 2024 00:18:40 +0000
Message-ID: <342933.rc1767763883@nixpkgs.nixlore.dev>
In-Reply-To: <342933.rc1766632706@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.rc1766632706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1767763883
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "rime-ice";
> +  version = "2024.05.21";

I have add passthru.updateScript now, but not sure if it is correct, I have not used it before.
