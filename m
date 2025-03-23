From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 23 Mar 2025 21:14:18 +0000
Message-ID: <392449.rc2009258603@nixpkgs.nixlore.dev>
In-Reply-To: <392449.r2708807078@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev> <392449.r2708807078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#discussion_r2009258603
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware/package.nix b/pkgs/by-name/al/alterware/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  perl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "alterware";

```suggestion
  pname = "alterware-launcher";
```
