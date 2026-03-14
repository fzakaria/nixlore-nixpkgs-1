From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openleadr-rs: init at 0.1.3
Date: Sat, 14 Mar 2026 00:34:19 +0000
Message-ID: <351771.rc2934347833@nixpkgs.nixlore.dev>
In-Reply-To: <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
References: <351771@nixpkgs.nixlore.dev> <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351771#discussion_r2934347833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openleadr-rs/package.nix b/pkgs/by-name/op/openleadr-rs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "openleadr-rs";
> +  version = "v0.1.3";

```suggestion
  version = "0.1.3";

```
