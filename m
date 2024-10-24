From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Thu, 24 Oct 2024 15:23:38 +0000
Message-ID: <329527.rc1815224789@nixpkgs.nixlore.dev>
In-Reply-To: <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1815224789
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "openfoam-org";
> +  version = "12";
> +  src = fetchFromGitHub {
> +    owner = "OpenFOAM";
> +    repo = "OpenFOAM-12";
> +    rev = "refs/tags/version-12";
> +    hash = "sha256-1vFia30IzuSOLL5d3oNrRWSr8EUzwti9wOarUUa2SHM=";

```suggestion
    hash = "sha256-++WRLffDiFeYo5Fv3zBjgmV+PqwYTTtuvqjx4iKF5RI=";
```
