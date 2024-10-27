From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versatiles: init at 0.12.10
Date: Sun, 27 Oct 2024 06:03:18 +0000
Message-ID: <350343.rc1817989138@nixpkgs.nixlore.dev>
In-Reply-To: <350343.patch.caad3ec53067@nixpkgs.nixlore.dev>
References: <350343@nixpkgs.nixlore.dev> <350343.patch.caad3ec53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350343#discussion_r1817989138
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mainProgram = "versatiles";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +      "x86_64-windows"
> +    ];

```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
```
