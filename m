From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Wed, 07 Feb 2024 12:36:26 +0000
Message-ID: <286685.rc1481408558@nixpkgs.nixlore.dev>
In-Reply-To: <286685.patch.ea7101783c47@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.patch.ea7101783c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1481408558
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, temurin-jre-bin-11
> +, bash
> +, suitesparse
> +, nixosTests
> +, ...

```suggestion
```
