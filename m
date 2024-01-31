From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 15:37:59 +0000
Message-ID: <278454.rc1473039218@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1473039218
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,103 @@
> +{ lib, callPackage, fetchFromGitHub, nixosTests, python3, python3Packages, writeShellScript }: let
> +  version = "1.0.0-RC2";

Nit:

```suggestion
{ lib, callPackage, fetchFromGitHub, nixosTests, python3, python3Packages, writeShellScript }:

let
  version = "1.0.0-RC2";
```

There are no clear rules on this yet but this is pretty ugly and not done elsewhere in Nixpkgs.
