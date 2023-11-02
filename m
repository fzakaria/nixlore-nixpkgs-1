From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aw-core: 0.5.15 -> 0.5.16
Date: Thu, 02 Nov 2023 11:28:48 +0000
Message-ID: <264918.rc1379959823@nixpkgs.nixlore.dev>
In-Reply-To: <264918.patch.1ff092a11233@nixpkgs.nixlore.dev>
References: <264918@nixpkgs.nixlore.dev> <264918.patch.1ff092a11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264918#discussion_r1379959823
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
> @@ -27,7 +27,7 @@ buildPythonPackage rec {
>      owner = "ActivityWatch";
>      repo = "aw-core";
>      rev = "v${version}";
> -    sha256 = "sha256-3cz79gSkmbGtCKnLGA4HGG5dLu7QB4ZtMnNGrSYB17U=";
> +    sha256 = "sha256-7xT7bOGzH5G4WpgNo8pDyiQqX0dWNLNHpgssozUa9kQ=";

```suggestion
    hash = "sha256-7xT7bOGzH5G4WpgNo8pDyiQqX0dWNLNHpgssozUa9kQ=";
```
This is not a blocker.
