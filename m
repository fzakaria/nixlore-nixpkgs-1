From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nvchecker: set passthru.optional-dependencies
Date: Thu, 21 Mar 2024 08:08:22 +0000
Message-ID: <297257.rc1533399205@nixpkgs.nixlore.dev>
In-Reply-To: <297257.patch.1f1cce5104b4@nixpkgs.nixlore.dev>
References: <297257@nixpkgs.nixlore.dev> <297257.patch.1f1cce5104b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297257#discussion_r1533399205
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
> @@ -71,6 +74,13 @@ buildPythonPackage rec {
>      "-m 'not needs_net'"
>    ];
>  
> +  passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```
We now accept the bare `optional-dependencies` since https://github.com/NixOS/nixpkgs/commit/b9138b7c072f55dcfd7b8c0747c3c4291bd0b28e
