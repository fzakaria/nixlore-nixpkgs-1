From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chemacs2: init at 0-unstable-2023-01-20
Date: Mon, 29 Apr 2024 21:04:44 +0000
Message-ID: <307593.rc1583768728@nixpkgs.nixlore.dev>
In-Reply-To: <307593.rc1583340811@nixpkgs.nixlore.dev>
References: <307593@nixpkgs.nixlore.dev> <307593.rc1583340811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307593#discussion_r1583768728
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chemacs2/package.nix b/pkgs/by-name/ch/chemacs2/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenvNoCC,
> +  unstableGitUpdater,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "chemacs2";

`Chemacs` 1 is the old and deprecated package. 
I will fix this.
