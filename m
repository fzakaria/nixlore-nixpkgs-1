From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 18:43:16 +0000
Message-ID: <409314.rc2100943082@nixpkgs.nixlore.dev>
In-Reply-To: <409314.rc2100939360@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.rc2100939360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100943082
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -104,14 +104,6 @@ in
> [...]
>                };
> -              root = lib.mkOption {
> -                type = lib.types.path;
> -                default = "${cfg.dataDir}/static/data";
> -                defaultText = lib.literalExpression ''
> -                  "''${config.services.omnom.dataDir}/static/data"
> -                '';
> -                description = "Where the snapshots are saved.";

There's no point, the module was added after 24.11 release and doesn't even work right now.
