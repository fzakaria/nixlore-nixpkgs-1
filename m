From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timple: init at 0.1.8
Date: Fri, 20 Jun 2025 02:56:31 +0000
Message-ID: <418308.rc2157944550@nixpkgs.nixlore.dev>
In-Reply-To: <418308.patch.5de22fc6efad@nixpkgs.nixlore.dev>
References: <418308@nixpkgs.nixlore.dev> <418308.patch.5de22fc6efad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418308#discussion_r2157944550
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timple/default.nix b/pkgs/development/python-modules/timple/default.nix
> @@ -0,0 +1,45 @@
> +{
> +  # lib & utils
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pythonOlder,
> +  nix-update-script,

```suggestion
  nix-update-script,
  setuptools,
```
