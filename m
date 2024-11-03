From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 03 Nov 2024 23:35:53 +0000
Message-ID: <306767.rc1827093114@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1827093114
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    longDescription = ''
> +      This is a port of Ryan Dywer's decompilation of classic N64 shooter Perfect Dark to modern systems.
> +
> +      You'll need to provide a copy of the ROM at $HOME/.local/share/perfectdark/data/pd.${romID}.z64 to launch to game.
> +
> +      You can also change the ROM variant of this game with an expression like this:
> +
> +      `pd.override { romID = "jpn-final" }`

```suggestion
      ```nix
      perfect_dark.override { romID = "jpn-final" }
      ```
```
This should get you some minor syntax highlighting on search.nixos.org.
