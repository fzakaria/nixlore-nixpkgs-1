From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Thu, 15 May 2025 13:39:57 +0000
Message-ID: <405626.rc2091202687@nixpkgs.nixlore.dev>
In-Reply-To: <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2091202687
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mini-redis/package.nix b/pkgs/by-name/mi/mini-redis/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An incomplete, idiomatic implementation of a Redis client and server built with Tokio, for learning purposes";
> +    homepage = "https://github.com/tokio-rs/mini-redis";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nomaterials ];
> +    platforms = lib.platforms.all;

```suggestion
```

`rustPlatform.buildRustPackage` sets available platforms
