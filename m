From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-obsidian: init at 0.1.0
Date: Thu, 09 May 2024 03:27:07 +0000
Message-ID: <310269.rc1594920467@nixpkgs.nixlore.dev>
In-Reply-To: <310269.r2047083097@nixpkgs.nixlore.dev>
References: <310269@nixpkgs.nixlore.dev> <310269.r2047083097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310269#discussion_r1594920467
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-obsidian/package.nix b/pkgs/by-name/ro/rofi-obsidian/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Launch your Obsidian vaults from the comfort of rofi";
> +    homepage = "https://github.com/Nydragon/rofi-obsidian";
> +    license = lib.licenses.unlicense;
> +    maintainers = with maintaingers; [ nydragon ];
> +    mainProgram = "rofi-obsidian";
> +  };

```suggestion
  meta = {
    description = "Launch your Obsidian vaults from the comfort of rofi";
    homepage = "https://github.com/Nydragon/rofi-obsidian";
    license = lib.licenses.unlicense;
    maintainers = with lib.maintaingers; [ nydragon ];
    mainProgram = "rofi-obsidian";
  };
```
