From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brax: init at 0.12.1, python3Packages.mujoco-mjx: init at 3.3.0, python3Packages.pytinyrenderer: init at 0.0.14
Date: Wed, 09 Apr 2025 12:46:13 +0000
Message-ID: <393394.rc2035294244@nixpkgs.nixlore.dev>
In-Reply-To: <393394.patch.555d7ca7db05@nixpkgs.nixlore.dev>
References: <393394@nixpkgs.nixlore.dev> <393394.patch.555d7ca7db05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393394#discussion_r2035294244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
> @@ -0,0 +1,103 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  absl-py,

```suggestion
  setuptools,
  
  # dependencies
  absl-py,
```
