From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yalc: migrate from nodePackages
Date: Tue, 05 Nov 2024 07:38:48 +0000
Message-ID: <323301.rc1828864192@nixpkgs.nixlore.dev>
In-Reply-To: <323301.rc1827166702@nixpkgs.nixlore.dev>
References: <323301@nixpkgs.nixlore.dev> <323301.rc1827166702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323301#discussion_r1828864192
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchYarnDeps,
> +  nodejs,
> +  yarnBuildHook,
> +  yarnConfigHook,
> +  yarnInstallHook,
> +}:
> +
> +stdenv.mkDerivation rec {

good call on both of those, NoCC is definitely a good closure size optimization that I missed.
