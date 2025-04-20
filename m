From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: add htpasswd-file setting
Date: Sun, 20 Apr 2025 02:54:07 +0000
Message-ID: <398536.rc2051621963@nixpkgs.nixlore.dev>
In-Reply-To: <398536.rc2051586065@nixpkgs.nixlore.dev>
References: <398536@nixpkgs.nixlore.dev> <398536.rc2051586065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398536#discussion_r2051621963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -84,6 +90,7 @@ in
>          ExecStart = ''
>            ${cfg.package}/bin/rest-server \
>            --path ${cfg.dataDir} \
> +          --htpasswd-file ${cfg.htpasswd-file} \

Already fixed on master.
