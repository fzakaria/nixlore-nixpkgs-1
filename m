From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Fri, 13 Sep 2024 15:20:30 +0000
Message-ID: <341598.rc1759061005@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1759061005
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    maintainers = [
> +      lib.maintainers.NiklasVousten
> +    ];
> +    meta.platforms = with lib.platforms; [
> +      linux
> +      windows
> +      darwin
> +    ];

```suggestion
    platforms = lib.platforms.all;
```
