From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.2
Date: Fri, 21 Mar 2025 21:00:36 +0000
Message-ID: <391823.rc2008323932@nixpkgs.nixlore.dev>
In-Reply-To: <391823.patch.40b6b9ac860a@nixpkgs.nixlore.dev>
References: <391823@nixpkgs.nixlore.dev> <391823.patch.40b6b9ac860a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391823#discussion_r2008323932
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    owner = "Abdenasser";
> +    repo = "neohtop";
> +    tag = "v${version}";
> +    hash = "sha256-5hDxMQlDPXf0llu51Hwb/9n0GX0YSvVJUS+RvEiLsnM=";
> +  };
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit src;

```suggestion
    inherit (finalAttrs) src;
```
