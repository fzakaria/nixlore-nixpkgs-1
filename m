From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-meta: add defaults for messenger
Date: Tue, 16 Jul 2024 18:51:34 +0000
Message-ID: <307803.rc1679918529@nixpkgs.nixlore.dev>
In-Reply-To: <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev> <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803#discussion_r1679918529
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-sqlite.nix b/nixos/tests/matrix/mautrix-meta-sqlite.nix
> @@ -76,6 +77,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
>              };
>  
>              bridge.permissions."@${username}:server" = "user";
> +            bridgemanagement_room_text.welcome = "Hello, I'm an mautrix bridge bot.";

typo
