From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Wed, 25 Jun 2025 21:47:39 +0000
Message-ID: <420044.rc2167694243@nixpkgs.nixlore.dev>
In-Reply-To: <420044.patch.d6e9e4dd51e7@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev> <420044.patch.d6e9e4dd51e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#discussion_r2167694243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "systemd-lsp";
> +  version = "2025-06-25";

```suggestion
  version = "0-unstable-2025-06-25";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
