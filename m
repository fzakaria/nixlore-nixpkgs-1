From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vndr: migrate to buildGoModule
Date: Thu, 13 Jun 2024 17:31:05 +0000
Message-ID: <318798.rc1638642418@nixpkgs.nixlore.dev>
In-Reply-To: <318798.patch.6312c83e4a29@nixpkgs.nixlore.dev>
References: <318798@nixpkgs.nixlore.dev> <318798.patch.6312c83e4a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318798#discussion_r1638642418
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vn/vndr/package.nix b/pkgs/by-name/vn/vndr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  patches = [
> +    # Migrate the project to Go modules.
> +    (fetchpatch {
> +      url = "https://github.com/LK4D4/vndr/commit/9f7c8344a3114d96ad2ef43d070a731285a23dc0.patch";
> +      sha256 = "sha256-AzsnuOWeXVOelvdBcOzqn1A5L7qcg77mRvB2C3UpxqI=";
> +    })
> +  ];
> +

```suggestion
```
