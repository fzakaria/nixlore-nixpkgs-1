From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Sat, 27 Jul 2024 06:27:33 +0000
Message-ID: <317377.rc1693885119@nixpkgs.nixlore.dev>
In-Reply-To: <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1693885119
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  rye,

```suggestion
```
unused
