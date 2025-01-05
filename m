From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add snapshotOnly option
Date: Sun, 05 Jan 2025 13:16:01 +0000
Message-ID: <369480.rc1903269286@nixpkgs.nixlore.dev>
In-Reply-To: <369480.rc1903163985@nixpkgs.nixlore.dev>
References: <369480@nixpkgs.nixlore.dev> <369480.rc1903163985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369480#discussion_r1903269286
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -185,6 +185,17 @@ in
>                    Setting it to null disables the timer, thus this instance can only be started manually.
>                  '';
>                };
> +              snapshotOnly = mkOption {

Okay, I'm convinced.
