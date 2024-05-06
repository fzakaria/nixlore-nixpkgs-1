From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add `package` option
Date: Mon, 06 May 2024 11:35:32 +0000
Message-ID: <309534.rc1590896825@nixpkgs.nixlore.dev>
In-Reply-To: <309534.patch.f959fd3fff60@nixpkgs.nixlore.dev>
References: <309534@nixpkgs.nixlore.dev> <309534.patch.f959fd3fff60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309534#discussion_r1590896825
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
> @@ -10,6 +10,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>          coreutils
>          procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
>        ];
> +      # TODO: remove if/when #267880 is merged and this is a default
> +      services.logrotate.enable = false;

This is a bit out of scope of this PR don't you think?

Maybe it deserve its own commit.
