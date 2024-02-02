From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrive: init at 0.10.0
Date: Fri, 02 Feb 2024 23:14:18 +0000
Message-ID: <285894.rc1476860605@nixpkgs.nixlore.dev>
In-Reply-To: <285894.patch.695c4343dab7@nixpkgs.nixlore.dev>
References: <285894@nixpkgs.nixlore.dev> <285894.patch.695c4343dab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285894#discussion_r1476860605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skrive/package.nix b/pkgs/by-name/sk/skrive/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +, stdenv
> +, fetchgit
> +, buildGoModule
> +}:
> +
> +buildGoModule rec {
> +  name = "skrive";
> +  version = "v0.5.0";

```suggestion
  version = "0.5.0";
```
