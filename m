From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: remove
Date: Mon, 19 May 2025 08:35:40 +0000
Message-ID: <407617.rc2095160875@nixpkgs.nixlore.dev>
In-Reply-To: <407617.patch.13dce3b2e004@nixpkgs.nixlore.dev>
References: <407617@nixpkgs.nixlore.dev> <407617.patch.13dce3b2e004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407617#discussion_r2095160875
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1196,6 +1196,7 @@ mapAliases {
>    microcodeAmd = microcode-amd; # Added 2024-09-08
>    microcodeIntel = microcode-intel; # Added 2024-09-08
>    micropad = throw "micropad has been removed, since it was unmaintained and blocked the Electron 27 removal."; # Added 2025-02-24
> +  microsoft-edge = throw "microsoft-edge has been removed due to lack of maintenance";

```suggestion
  microsoft-edge = throw "microsoft-edge has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
```

Just to emphasize that upstream is fine and the package could possibly re-introduced if a set of maintainers/committers are willing to take care of it.
The date is helpful for the `maintainers/scripts/remove-old-aliases.py` maintenance script.
