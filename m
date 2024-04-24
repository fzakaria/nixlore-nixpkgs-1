From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 24 Apr 2024 15:26:33 +0000
Message-ID: <306457.rc1578086060@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1578086060
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -651,10 +653,6 @@ in
>        environment = {
>          USER = cfg.user;
>          HOME = cfg.stateDir;
> -        # `GITEA_` prefix until https://codeberg.org/forgejo/forgejo/issues/497
> -        # is resolved.
> -        GITEA_WORK_DIR = cfg.stateDir;
> -        GITEA_CUSTOM = cfg.customDir;

Same as above^
