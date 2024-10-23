From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Wed, 23 Oct 2024 06:40:58 +0000
Message-ID: <329527.rc1811970605@nixpkgs.nixlore.dev>
In-Reply-To: <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1811970605
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenFOAM";
> +    repo = "OpenFOAM-12";
> +    rev = "858aab68ade2864dc8eb29b0a316d4c0fe6df1c9";
> +    hash = "sha256-1vFia30IzuSOLL5d3oNrRWSr8EUzwti9wOarUUa2SHM=";
> +  };
> +  meta = with lib; {
> +    description = "The open source CFD toolkit (openfoam.org)";

```suggestion
    description = "Open source computational fluid dynamics toolkit";
```
