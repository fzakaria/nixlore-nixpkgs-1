From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 09:18:31 +0000
Message-ID: <320599.rc1824128813@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.cec46d3b0693@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.cec46d3b0693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1824128813
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvatlas/package.nix b/pkgs/by-name/uv/uvatlas/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "uvatlas";
> +  version = "2024.06";
> +
> +  src = fetchFromGitHub {
> +    owner = "Microsoft";
> +    repo = "UVAtlas";
> +    rev = "jun2024";

```suggestion
    rev = "refs/tags/jun2024";
```
