From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: 0.2-e4675e3 -> unstable-2024-04-08
Date: Wed, 31 Jul 2024 09:37:38 +0000
Message-ID: <331230.rc1698216640@nixpkgs.nixlore.dev>
In-Reply-To: <331230.patch.06880ef5872f@nixpkgs.nixlore.dev>
References: <331230@nixpkgs.nixlore.dev> <331230.patch.06880ef5872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331230#discussion_r1698216640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
> @@ -3,24 +3,24 @@
> [...]
>  , nix
> +, nixVersions
>  , perl
>  , makeWrapper
>  , nixosTests
>  }:
>  
>  let

```suggestion
```
