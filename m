From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss: update feed-icons handling
Date: Thu, 20 Feb 2025 21:28:56 +0000
Message-ID: <371761.rc1964364663@nixpkgs.nixlore.dev>
In-Reply-To: <371761.patch.1d27d0ae3819@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev> <371761.patch.1d27d0ae3819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761#discussion_r1964364663
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -614,7 +616,7 @@ let
>        "d '${cfg.root}/cache/upload' 0755 ${cfg.user} tt_rss - -"
>        "d '${cfg.root}/cache/images' 0755 ${cfg.user} tt_rss - -"
>        "d '${cfg.root}/cache/export' 0755 ${cfg.user} tt_rss - -"
> -      "d '${cfg.root}/feed-icons' 0755 ${cfg.user} tt_rss - -"
> +      "d '${cfg.root}/cache/feed-icons' 0755 ${cfg.user} tt_rss - -"

Good catch !
