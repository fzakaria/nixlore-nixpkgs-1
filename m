From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: init at 0.4.0
Date: Fri, 05 Jul 2024 03:41:46 +0000
Message-ID: <324393.rc1666209709@nixpkgs.nixlore.dev>
In-Reply-To: <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
References: <324393@nixpkgs.nixlore.dev> <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324393#discussion_r1666209709
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform

```suggestion
, rustPlatform
, makeBinaryWrapper
, additionalPrograms ? [ ]
```
