From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Mon, 03 Jun 2024 13:57:33 +0000
Message-ID: <262892.rc1624509361@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1624353731@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1624353731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1624509361
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -887,6 +887,7 @@ in {
>    systemd-homed = handleTest ./systemd-homed.nix {};
>    systemtap = handleTest ./systemtap.nix {};
>    tandoor-recipes = handleTest ./tandoor-recipes.nix {};
> +  tandoor-recipes-script-name = handleTest ./tandoor-recipes-script-name.nix {};

Done but doesn't build
