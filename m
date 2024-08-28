From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 28 Aug 2024 09:29:45 +0000
Message-ID: <325630.rc1734329632@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675559328@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675559328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1734329632
X-GitHub-Login: SuperSandro2000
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

We nowdays use nixfmt-rfc-style for new files.
