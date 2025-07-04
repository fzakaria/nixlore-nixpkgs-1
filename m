From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ggwave: init at unstable-2025-03-21
Date: Fri, 04 Jul 2025 03:27:56 +0000
Message-ID: <401141.rc2184228111@nixpkgs.nixlore.dev>
In-Reply-To: <401141.patch.4449c1084a2c@nixpkgs.nixlore.dev>
References: <401141@nixpkgs.nixlore.dev> <401141.patch.4449c1084a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401141#discussion_r2184228111
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/ggwave/package.nix b/pkgs/by-name/gg/ggwave/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ggwave";
> +  version = "unstable-2025-03-21";

[version must start with a digit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)

```suggestion
  version = "1.5.2-unstable-2025-03-21";
```
