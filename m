From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Tue, 03 Sep 2024 20:40:46 +0000
Message-ID: <323231.rc1742663378@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1742663378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,149 @@
> [...]
> -    maintainers = with maintainers; [ Golo300 ];
> -    platforms = builtins.attrNames sources;
> -    mainProgram = "stash";
> -  };
> -})
> +    meta = {
> +      mainProgram = "stash";
> +      description = "An organizer for your adult videos/images, written in Go";

```suggestion
      description = "Organizer for your adult videos/images";
```
