From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.aiomultiprocess: 0.9.0 -> 0.9.1
Date: Wed, 24 Apr 2024 17:30:04 +0000
Message-ID: <306580.rc1578267556@nixpkgs.nixlore.dev>
In-Reply-To: <306580.patch.1d81f66f1c12@nixpkgs.nixlore.dev>
References: <306580@nixpkgs.nixlore.dev> <306580.patch.1d81f66f1c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306580#discussion_r1578267556
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiomultiprocess/default.nix b/pkgs/development/python-modules/aiomultiprocess/default.nix
> @@ -1,25 +1,27 @@
> [...]
> -, pythonOlder
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  flit-core,
> +  pytestCheckHook,
> +  pythonOlder,

You shouldn't change the format of the arguments; it's [Nixpkgs standard convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax).
