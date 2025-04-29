From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Tue, 29 Apr 2025 11:28:10 +0000
Message-ID: <350065.rc2066118500@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2066118500
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  dotnet-sdk_8,
> +  dotnet-aspnetcore_8,
> +  nixosTests,
> +  lib,
> +  mediainfo,
> +  rhash,
> +  nix-update-script

`nixfmt-check` is complaining again:
```suggestion
  nix-update-script,
```

In the future you could try running `nix fmt` inside the `nixpkgs` folder to format every file. At first it can takes a few minutes but after that its ~300ms.
