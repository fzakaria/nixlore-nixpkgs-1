From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sat, 31 May 2025 09:37:41 +0000
Message-ID: <412589.rc2117630530@nixpkgs.nixlore.dev>
In-Reply-To: <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev> <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#discussion_r2117630530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  offlineCache = yarn-berry.fetchYarnBerryDeps {
> +    inherit (finalAttrs) src missingHashes;
> +    hash = "sha256-Yd1rHcPxKjGe8P1OuGrFjKgBnGTD+bSJP1iA0yHM6uM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    yarn

```suggestion
    yarn-berry
```
