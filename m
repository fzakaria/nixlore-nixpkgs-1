From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Wed, 16 Apr 2025 23:17:49 +0000
Message-ID: <399316.rc2047917947@nixpkgs.nixlore.dev>
In-Reply-To: <399316.patch.f65abc7ce47c@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev> <399316.patch.f65abc7ce47c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#discussion_r2047917947
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pkg-config,
> +  docker,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "wrkflw";
> +  version = "0-unstable-2024-01-19";

```suggestion
  version = "0-unstable-2025-04-14";
```
