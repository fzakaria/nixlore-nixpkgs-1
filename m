From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kind-lang: init at 0.1.0.0-unstable-2024-12-09
Date: Wed, 19 Feb 2025 07:05:28 +0000
Message-ID: <371934.rc1961069730@nixpkgs.nixlore.dev>
In-Reply-To: <371934.patch.0d9c02cd8892@nixpkgs.nixlore.dev>
References: <371934@nixpkgs.nixlore.dev> <371934.patch.0d9c02cd8892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371934#discussion_r1961069730
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kind-lang/derivation.nix b/pkgs/by-name/ki/kind-lang/derivation.nix
> @@ -0,0 +1,45 @@
> [...]
> +  hs-highlight,
> +  lib,
> +  mtl,
> +  parsec,
> +}:
> +mkDerivation {
> +  pname = "kind-lang";
> +  version = "0.1.0.0";

```suggestion
  version = "0.3-unstable-2024-12-09";

```
