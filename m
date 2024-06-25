From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 25 Jun 2024 11:53:02 +0000
Message-ID: <318552.rc1652662011@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2138445071@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2138445071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1652662011
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/generic.nix b/pkgs/by-name/do/doomsday-engine/generic.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Doom / Heretic / Hexen port with enhanced graphics";
> +    homepage = "https://dengine.net/";
> +    license = with lib.licenses; [
> +      gpl3 # Applications
> +      lgpl3 # Core libraries
> +    ];
> +    maintainers = with lib.maintainers; [ pluiedev ];

```suggestion
    maintainers = with lib.maintainers; [ pluiedev ];
    mainProgram = "doomsday-engine";
```
not sure if this is the actual binary name, but you get the point :p
