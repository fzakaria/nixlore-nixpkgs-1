From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcool-qingke-huangyou: init at 1.000
Date: Thu, 03 Jul 2025 08:49:25 +0000
Message-ID: <422006.rc2182229183@nixpkgs.nixlore.dev>
In-Reply-To: <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
References: <422006@nixpkgs.nixlore.dev> <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422006#discussion_r2182229183
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  unzip,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "zcool-qingke-huangyou";
> +  version = "1.000";

Where did you get the version from? Neither the repo nor the entry on Google Fonts contains it
