From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: Add `environmentFile` option
Date: Thu, 15 Aug 2024 13:26:08 +0000
Message-ID: <334830.rc1718403336@nixpkgs.nixlore.dev>
In-Reply-To: <334830.rc1718315214@nixpkgs.nixlore.dev>
References: <334830@nixpkgs.nixlore.dev> <334830.rc1718315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334830#discussion_r1718403336
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -83,6 +94,7 @@ in
>  
>        serviceConfig = {
>          ExecStart = "${lib.getExe cfg.package} serve --host ${cfg.host} --port ${toString cfg.port}";
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

Fair enough, all good. Thanks!
