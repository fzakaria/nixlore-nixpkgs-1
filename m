From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnd-name: init at 1.0.0
Date: Thu, 21 Mar 2024 11:03:15 +0000
Message-ID: <297493.rc1533667282@nixpkgs.nixlore.dev>
In-Reply-To: <297493.patch.f570224278ab@nixpkgs.nixlore.dev>
References: <297493@nixpkgs.nixlore.dev> <297493.patch.f570224278ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297493#discussion_r1533667282
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnd-name/package.nix b/pkgs/by-name/rn/rnd-name/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  vendorHash = null;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    platforms = lib.platforms.all;
> +    mainProgram = "rnd-name";
> +    description = " Random strings that are easy to recognize";

```suggestion
    description = "Random strings that are easy to recognize";
```
