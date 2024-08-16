From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a couple kwin6 scripts
Date: Fri, 16 Aug 2024 09:28:47 +0000
Message-ID: <335040.rc1719598385@nixpkgs.nixlore.dev>
In-Reply-To: <335040.patch.32109a4116bf@nixpkgs.nixlore.dev>
References: <335040@nixpkgs.nixlore.dev> <335040.patch.32109a4116bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335040#discussion_r1719598385
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/karousel/default.nix b/pkgs/kde/third-party/karousel/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  kpackage,
> +  kwin,
> +  nodejs,
> +  typescript,
> +}:
> +
> +stdenv.mkDerivation rec {

optional: How about using `finalAttrs`, just like you did in the other file?
