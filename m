From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sat, 26 Apr 2025 20:23:00 +0000
Message-ID: <350065.rc2061595831@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2061595831
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1205,6 +1205,7 @@ in
>    shadowsocks = handleTest ./shadowsocks { };
>    shattered-pixel-dungeon = handleTest ./shattered-pixel-dungeon.nix { };
>    shiori = handleTest ./shiori.nix { };
> +  shoko = handleTest ./shoko.nix {};

nixfmt-check is failing, to fix:
```suggestion
  shoko = handleTest ./shoko.nix { };
```
