From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Fri, 03 Jan 2025 14:30:55 +0000
Message-ID: <369729.rc1901837774@nixpkgs.nixlore.dev>
In-Reply-To: <369729.patch.aa1203429f56@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev> <369729.patch.aa1203429f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#discussion_r1901837774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -1,52 +1,218 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "orca-slicer";
> +  version = "2f55dd7cfe3e3d2c41fdd73dddc31f1c5dcbdf83";
> +
> +  src = fetchFromGitHub {
> +    owner = "SoftFever";
> +    repo = "OrcaSlicer";
> +    rev = version;

```suggestion
    tag = finalAttrs.version;
```
