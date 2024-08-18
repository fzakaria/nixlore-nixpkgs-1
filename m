From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafc-ce: init at 2.0.1
Date: Sun, 18 Aug 2024 00:16:21 +0000
Message-ID: <335230.rc1720863125@nixpkgs.nixlore.dev>
In-Reply-To: <335230.patch.e3e9e9dcd08a@nixpkgs.nixlore.dev>
References: <335230@nixpkgs.nixlore.dev> <335230.patch.e3e9e9dcd08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335230#discussion_r1720863125
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildDotnetModule,
> +  pkgs,

```suggestion
  dotnetCorePackages,
  SDL2,
  SLD2_image,
  SDL2_ttd,
```
`pkgs` should not be used inside the Nixpkgs package set.
