From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Thu, 15 May 2025 13:39:38 +0000
Message-ID: <405626.rc2091201926@nixpkgs.nixlore.dev>
In-Reply-To: <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2091201926
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mini-redis/package.nix b/pkgs/by-name/mi/mini-redis/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An incomplete, idiomatic implementation of a Redis client and server built with Tokio, for learning purposes";

```suggestion
    description = "Incomplete, idiomatic implementation of a Redis client and server built with Tokio, for learning purposes";
```
