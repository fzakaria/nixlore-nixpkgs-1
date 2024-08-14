From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylance: 0.15.0 -> 0.16.1, python312Packages:lancedb: 0.11.0 -> 0.12.0
Date: Wed, 14 Aug 2024 14:12:41 +0000
Message-ID: <334408.rc1717013334@nixpkgs.nixlore.dev>
In-Reply-To: <334408.patch.fe9672d24ed3@nixpkgs.nixlore.dev>
References: <334408@nixpkgs.nixlore.dev> <334408.patch.fe9672d24ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334408#discussion_r1717013334
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
> @@ -63,6 +64,7 @@ buildPythonPackage rec {
>    dependencies = [
>      numpy
>      pyarrow
> +    torch

`torch` is not a dependency.
Please add it to `optional-dependencies.torch`.
https://github.com/lancedb/lance/blob/508c1a1a856d350f95aeddbd4256366274e7f305/python/pyproject.toml#L3
