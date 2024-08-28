From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: 5.15.0 -> 5.16.0, closes #333713
Date: Wed, 28 Aug 2024 15:43:51 +0000
Message-ID: <336516.c2315708671@nixpkgs.nixlore.dev>
In-Reply-To: <336516@nixpkgs.nixlore.dev>
References: <336516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336516#issuecomment-2315708671
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wrapGAppsHook" at /ofborg/checkout/3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/applications/audio/tidal-hifi/default.nix:7, did you mean "wrapGAppsHook3" or "wrapGAppsHook4"?'
``` 
You need to use ``wrapGAppsHook3`` ;P
