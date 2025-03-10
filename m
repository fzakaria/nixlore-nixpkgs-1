From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Mon, 10 Mar 2025 17:43:57 +0000
Message-ID: <344687.rc1987755732@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1987755732
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      A standalone audio sending node based on Lavaplayer and Koe. Allows for sending audio without it ever reaching any of your shards.
> +
> +      Being used in production by FredBoat, Dyno, LewdBot, and more.
> +    '';
> +    homepage = "https://lavalink.dev/";
> +    changelog = "https://github.com/lavalink-devs/Lavalink/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nanoyaki ];

```suggestion
    maintainers = with lib.maintainers; [ nanoyaki ];
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
```
