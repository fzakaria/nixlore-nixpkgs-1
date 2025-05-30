From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 21:11:09 +0000
Message-ID: <412473.rc2116664065@nixpkgs.nixlore.dev>
In-Reply-To: <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116664065
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # patchShebangs,
> +  lib,
> +  ...
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "pokemon-colorscripts";
> +  version = "2024-10-19-8fab453";

```suggestion
  version = "0-unstable-2024-10-19";
```
