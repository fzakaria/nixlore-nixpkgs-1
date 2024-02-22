From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Thu, 22 Feb 2024 20:45:48 +0000
Message-ID: <289934.rc1499914355@nixpkgs.nixlore.dev>
In-Reply-To: <289934.patch.41f9a37ee4b3@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.patch.41f9a37ee4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1499914355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, nixosTests
> +, lib
> +, ...
> +}:
> +let
> +  name = "scrutiny";

```suggestion
  pname = "scrutiny";
```
since this is used as pname, we might as well name it like this
