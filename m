From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp4fpsmod: init at 0.27
Date: Sat, 02 Nov 2024 14:53:31 +0000
Message-ID: <333636.rc1826582937@nixpkgs.nixlore.dev>
In-Reply-To: <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
References: <333636@nixpkgs.nixlore.dev> <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333636#discussion_r1826582937
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    license = with lib.licenses; [
> +      # All files are distributed as Public Domain, except for the followings:
> +      mpl11 # mp4v2
> +      boost # Boost
> +      bsd2 # FreeBSD CVS
> +    ];
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ huggy ];

```suggestion
    maintainers = with lib.maintainers; [ huggy ];
    mainProgram = "mp4fpsmod";
```
