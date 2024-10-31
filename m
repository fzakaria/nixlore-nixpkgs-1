From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.orbax-checkpoint: 0.6.4 -> 0.10.2
Date: Thu, 31 Oct 2024 16:13:11 +0000
Message-ID: <347112.rc1824761677@nixpkgs.nixlore.dev>
In-Reply-To: <347112.rc1824710732@nixpkgs.nixlore.dev>
References: <347112@nixpkgs.nixlore.dev> <347112.rc1824710732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347112#discussion_r1824761677
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -91,7 +91,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Orbax provides common utility libraries for JAX users";
>      homepage = "https://github.com/google/orbax/tree/main/checkpoint";
> -    changelog = "https://github.com/google/orbax/releases/tag/v${version}";
> +    changelog = "https://github.com/google/orbax/blob/${lib.removePrefix "refs/tags" src.rev}/checkpoint/CHANGELOG.md";

This ended up being harder than I thought X)
