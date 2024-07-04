From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Thu, 04 Jul 2024 13:03:34 +0000
Message-ID: <318188.rc1665684768@nixpkgs.nixlore.dev>
In-Reply-To: <318188.rc1634751910@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev> <318188.rc1634751910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#discussion_r1665684768
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/geoserver.nix b/nixos/modules/services/web-apps/geoserver.nix
> @@ -0,0 +1,76 @@
> [...]
> +      environment = {
> +        GEOSERVER_HOME = "${cfg.package}/share/geoserver";
> +        GEOSERVER_DATA_DIR = "${cfg.datadir}";
> +        JAVA_OPTS = "${cfg.jvmOpts}";
> +      };
> +
> +      serviceConfig = {
> +        User = cfg.user;

@rolfschr , are you still interested in finishing this PR ?
