From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: add htpasswd-file setting
Date: Sun, 20 Apr 2025 19:12:09 +0000
Message-ID: <398536.rc2051789485@nixpkgs.nixlore.dev>
In-Reply-To: <398536.rc2051557724@nixpkgs.nixlore.dev>
References: <398536@nixpkgs.nixlore.dev> <398536.rc2051557724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398536#discussion_r2051789485
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -36,6 +36,12 @@ in
>        '';
>      };
>  
> +    htpasswd-file = lib.mkOption {
> +      default = null;
> +      type = lib.types.nullOr lib.types.path;
> +      description = "The path to the servers .htpasswd file. Defaults to {dataDir}/htpasswd.";

Whelp. Should I open another PR to fix this?
