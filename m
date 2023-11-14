From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: update elasticsearch configuration
Date: Tue, 14 Nov 2023 20:33:53 +0000
Message-ID: <262601.rc1393241540@nixpkgs.nixlore.dev>
In-Reply-To: <262601.rc1391351710@nixpkgs.nixlore.dev>
References: <262601@nixpkgs.nixlore.dev> <262601.rc1391351710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262601#discussion_r1393241540
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -33,13 +33,15 @@ let
>      PAPERCLIP_ROOT_PATH = "/var/lib/mastodon/public-system";
>      PAPERCLIP_ROOT_URL = "/system";
>      ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
> -    ES_HOST = cfg.elasticsearch.host;
> -    ES_PORT = toString(cfg.elasticsearch.port);
> +    ES_PRESET = cfg.elasticsearch.preset;

Fixed.
