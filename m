From: "MichaelXavier" <MichaelXavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: add htpasswd-file setting
Date: Mon, 21 Apr 2025 01:51:20 +0000
Message-ID: <398536.rc2051869004@nixpkgs.nixlore.dev>
In-Reply-To: <398536.rc2051557724@nixpkgs.nixlore.dev>
References: <398536@nixpkgs.nixlore.dev> <398536.rc2051557724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398536#discussion_r2051869004
X-GitHub-Login: MichaelXavier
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

Embarrassingly, I'm not actually sure. I haven't contributed to this project before. A new PR seems like the way to go though.
