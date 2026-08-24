From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 24 Aug 2026 05:43:40 +0000
Message-ID: <375846.rc3840954231@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc3258158575@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc3258158575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3840954231
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +
> +    systemd.tmpfiles.settings."10-rundeck" = {
> +      "${cfg.dataDir}" = {
> +        d = {
> +          mode = "0750";
> +          user = cfg.user;
> +          group = cfg.group;
> +        };

@liberodark What's the status about this ? ^^
