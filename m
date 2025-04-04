From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs-helper: remove package
Date: Fri, 04 Apr 2025 19:55:46 +0000
Message-ID: <389968.rc2029360791@nixpkgs.nixlore.dev>
In-Reply-To: <389968@nixpkgs.nixlore.dev>
References: <389968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389968#discussion_r2029360791
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecryptfs-helper/package.nix b/pkgs/by-name/ec/ecryptfs-helper/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  stdenvNoCC,
> +  fetchurl,
> +  python3,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "ecryptfs-helper";
> +  version = "unstable-2023-01-10";

```suggestion
  version = "0-unstable-2023-01-10";
```
