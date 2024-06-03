From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Mon, 03 Jun 2024 12:23:27 +0000
Message-ID: <262892.rc1624353731@nixpkgs.nixlore.dev>
In-Reply-To: <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1624353731
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -887,6 +887,7 @@ in {
>    systemd-homed = handleTest ./systemd-homed.nix {};
>    systemtap = handleTest ./systemtap.nix {};
>    tandoor-recipes = handleTest ./tandoor-recipes.nix {};
> +  tandoor-recipes-script-name = handleTest ./tandoor-recipes-script-name.nix {};

the commit message should be written as

```txt
nixosTests.tandoor-recipes-script-name: init
```

Besides I subscribe to ambroisie.
