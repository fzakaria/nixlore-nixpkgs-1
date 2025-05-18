From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaneuraou: init at 8.60
Date: Sun, 18 May 2025 05:20:13 +0000
Message-ID: <406363.rc2094367603@nixpkgs.nixlore.dev>
In-Reply-To: <406363.rc2092527598@nixpkgs.nixlore.dev>
References: <406363@nixpkgs.nixlore.dev> <406363.rc2092527598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406363#discussion_r2094367603
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaneuraou/package.nix b/pkgs/by-name/ya/yaneuraou/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      "OTHER",
> +  fetchFromGitHub,
> +  fetchurl,
> +  _7zz,
> +  nix-update-script,
> +}:
> +
> +clangStdenv.mkDerivation (finalAttrs: {

:+1: 

Added in https://github.com/NixOS/nixpkgs/pull/406363/commits/46c9904ade3137521f3f17adb8bbf6b67ae9478d
