From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinzel: init at 0-unstable-2020-07-22
Date: Wed, 12 Jun 2024 21:12:34 +0000
Message-ID: <318987.rc1637097647@nixpkgs.nixlore.dev>
In-Reply-To: <318987@nixpkgs.nixlore.dev>
References: <318987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318987#discussion_r1637097647
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinzel/package.nix b/pkgs/by-name/ci/cinzel/package.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenvNoCC, fetchFromGitHub, rename }:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "cinzel";
> +  version = "dd59849";

```suggestion
  version = "0-unstable-2020-07-22";
```
