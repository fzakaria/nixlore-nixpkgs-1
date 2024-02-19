From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add EasyRPG core
Date: Mon, 19 Feb 2024 18:12:54 +0000
Message-ID: <289443.rc1494904977@nixpkgs.nixlore.dev>
In-Reply-To: <289443.rc1494794406@nixpkgs.nixlore.dev>
References: <289443@nixpkgs.nixlore.dev> <289443.rc1494794406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289443#discussion_r1494904977
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/update_cores.py b/pkgs/applications/emulators/retroarch/update_cores.py
> @@ -50,6 +50,7 @@
>      "dolphin": {"repo": "dolphin"},
>      "dosbox": {"repo": "dosbox-libretro"},
>      "dosbox-pure": {"repo": "dosbox-pure", "owner": "schellingb"},
> +    "easyrpg": {"repo": "Player", "owner": "EasyRPG", "fetch_submodules": True, "rev": "0.8"},

Can you add this information as a comment so it is easier to update it later?
