From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.1 -> 0.14.2
Date: Tue, 12 Mar 2024 21:05:21 +0000
Message-ID: <295199.rc1522114504@nixpkgs.nixlore.dev>
In-Reply-To: <295199.patch.b0529146b9cb@nixpkgs.nixlore.dev>
References: <295199@nixpkgs.nixlore.dev> <295199.patch.b0529146b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295199#discussion_r1522114504
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
> @@ -1,7 +1,7 @@
> -{ lib, ... }:
> +{ pkgs, lib, ... }:

```suggestion
{ lib, gotosocial, ... }:
```
