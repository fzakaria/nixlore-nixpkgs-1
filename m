From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata make package upstream aligned
Date: Fri, 11 Jul 2025 23:05:46 +0000
Message-ID: <424414.rc2202039943@nixpkgs.nixlore.dev>
In-Reply-To: <424414.patch.3a5544302eac@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev> <424414.patch.3a5544302eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414#discussion_r2202039943
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -334,21 +336,28 @@ in
>          config.environment.etc."netdata/netdata.conf".source
>          config.environment.etc."netdata/conf.d".source
>        ];
> +      script = lib.concatLines [

Remove the changes from #424409
