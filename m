From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmsdials: init at 1.2.0
Date: Fri, 09 Aug 2024 15:20:05 +0000
Message-ID: <326255.rc1711664899@nixpkgs.nixlore.dev>
In-Reply-To: <326255.patch.c55eb12ca452@nixpkgs.nixlore.dev>
References: <326255@nixpkgs.nixlore.dev> <326255.patch.c55eb12ca452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326255#discussion_r1711664899
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsdials/default.nix b/pkgs/development/python-modules/cmsdials/default.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  poetry-core,
> +  pydantic,
> +  pythonRelaxDepsHook,

```suggestion
```
Sorry for the late review.
Besides this lgtm.
