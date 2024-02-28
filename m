From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daff: init at 1.3.46
Date: Wed, 28 Feb 2024 22:45:24 +0000
Message-ID: <291597.rc1506766304@nixpkgs.nixlore.dev>
In-Reply-To: <291597.patch.bc06b7de0a1c@nixpkgs.nixlore.dev>
References: <291597@nixpkgs.nixlore.dev> <291597.patch.bc06b7de0a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291597#discussion_r1506766304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daff/default.nix b/pkgs/development/python-modules/daff/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "daff"
> +  ];
> +
> +  meta = with lib; {
> +    description = "data diff";

```suggestion
    description = "Library for comparing tables, producing a summary of their differences, and using such a summary as a patch file";
```
