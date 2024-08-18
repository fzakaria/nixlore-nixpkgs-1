From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafc-ce: init at 2.0.1
Date: Sun, 18 Aug 2024 00:17:43 +0000
Message-ID: <335230.rc1720863256@nixpkgs.nixlore.dev>
In-Reply-To: <335230.patch.e3e9e9dcd08a@nixpkgs.nixlore.dev>
References: <335230@nixpkgs.nixlore.dev> <335230.patch.e3e9e9dcd08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335230#discussion_r1720863256
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Planner and analyzer for Factorio";
> +    longDescription = ''
> +      Yet Another Factorio Calculator or YAFC is a planner and analyzer.
> +      The main goal of YAFC is to help with heavily modded Factorio games.
> +
> +      YAFC Community Edition is an updated and actively-maintained version of the original YAFC.
> +    '';
> +    platforms = lib.systems.doubles.x86_64;

```suggestion
    platforms = lib.platforms.x86_64;
```
