From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.aiomultiprocess: 0.9.0 -> 0.9.1
Date: Wed, 24 Apr 2024 18:36:35 +0000
Message-ID: <306580.rc1578349077@nixpkgs.nixlore.dev>
In-Reply-To: <306580.rc1578267556@nixpkgs.nixlore.dev>
References: <306580@nixpkgs.nixlore.dev> <306580.rc1578267556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306580#discussion_r1578349077
X-GitHub-Login: fabaff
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

This is the new format that comes with RFC 0166.
