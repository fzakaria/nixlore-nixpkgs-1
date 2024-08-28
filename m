From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:18:48 +0000
Message-ID: <335631.rc1735302443@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.8442ed34aca5@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.8442ed34aca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735302443
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -111,28 +108,28 @@ in
>          option is set to a user other than root. The user will be given the
>          "hold" and "send" privileges on any pool that has datasets being sent
>          and the "create", "mount", "receive", and "rollback" privileges on
> -        any pool that has datasets being received.
> +        lib.any pool that has datasets being received.

revert
