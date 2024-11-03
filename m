From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 03 Nov 2024 23:35:01 +0000
Message-ID: <306767.rc1827092967@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1827092967
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +      You can also change the ROM variant of this game with an expression like this:
> +
> +      `pd.override { romID = "jpn-final" }`
> +
> +      Supported romIDs are `${lib.generators.toPretty { } roms}`.
> +
> +      `ntsc-final` the default as it is the only recommended one by upstream.

```suggestion
      `ntsc-final` is the default as it is the only one recommended by upstream.
```
