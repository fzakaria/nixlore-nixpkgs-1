From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Thu, 29 Aug 2024 02:06:57 +0000
Message-ID: <325630.rc1735475553@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675560081@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1735475553
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  openssl,
> +  stdenv,
> +}:
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "shark";
> +    version = "4.1.0";

Thanks @SuperSandro2000 !

Last release version was `4.0.1` and the latest commit was on `2024-05-25` so based on that, would it be correct to name the version as  `4.0.1-unstable-2024-05-25` ?
