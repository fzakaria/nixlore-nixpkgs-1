From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Thu, 25 Jul 2024 00:48:18 +0000
Message-ID: <329591.rc1690629134@nixpkgs.nixlore.dev>
In-Reply-To: <329591.patch.ee11ebc75274@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev> <329591.patch.ee11ebc75274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#discussion_r1690629134
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -1,13 +1,15 @@
> [...]
> +  functionDirs ? [ ],
> +  confDirs ? [ ],
> +  pluginPkgs ? [ ],
>    localConfig ? "",
> -  shellAliases ? {},
> -  runtimeInputs ? []
> +  shellAliases ? { },
> +  runtimeInputs ? [ ]

DO NOT FORMAT, at least in a stand alone commit.
