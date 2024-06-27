From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Thu, 27 Jun 2024 12:13:16 +0000
Message-ID: <318552.rc1657029163@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1657029163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/generic.nix b/pkgs/by-name/do/doomsday-engine/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +    license = with lib.licenses; [
> +      gpl3 # Applications
> +      lgpl3 # Core libraries
> +    ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;
> +    mainProgram = "doomsday";
> +  } // (drvArgs.meta or { });

```suggestion
  } // drvArgs.meta;
```
