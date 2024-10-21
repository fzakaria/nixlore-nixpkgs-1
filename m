From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Mon, 21 Oct 2024 03:28:30 +0000
Message-ID: <350085.rc1808055552@nixpkgs.nixlore.dev>
In-Reply-To: <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1808055552
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -133,15 +133,13 @@ in
>              description = "Executable to be run at torrent completion.";
>            };
>            options.umask = mkOption {
> -            type = types.int;
> -            default = 2;
> +            type = types.str;

This is a breaking change. Please consider if it is necessary. Also breaking changes have to be noted in release note.
