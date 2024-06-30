From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixjson: move out of node-packages
Date: Sun, 30 Jun 2024 09:38:06 +0000
Message-ID: <322568.rc1660113268@nixpkgs.nixlore.dev>
In-Reply-To: <322568.patch.5e32cc2824c0@nixpkgs.nixlore.dev>
References: <322568@nixpkgs.nixlore.dev> <322568.patch.5e32cc2824c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322568#discussion_r1660113268
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fixjson/package.nix b/pkgs/by-name/fi/fixjson/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub
> +}:
> +
> +buildNpmPackage {
> +  pname = "fixjson";
> +  version = "1.1.2";

```suggestion
  version = "1.1.2-unstable-2021-01-05";
```

Since upstream has no tags...
