From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Thu, 19 Sep 2024 11:01:47 +0000
Message-ID: <342933.rc1766632706@nixpkgs.nixlore.dev>
In-Reply-To: <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1766632706
X-GitHub-Login: jian-lin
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

Upstream seems to not cut releases regularly.  I think it is better to use the latest commit together with an update script.
