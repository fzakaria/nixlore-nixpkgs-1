From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: 28.0.11 -> 28.0.12, 29.0.8 -> 29.0.9, 30.0.1 -> 30.0.2
Date: Thu, 07 Nov 2024 20:40:30 +0000
Message-ID: <354314.rc1833339534@nixpkgs.nixlore.dev>
In-Reply-To: <354314.patch.eeed64041938@nixpkgs.nixlore.dev>
References: <354314@nixpkgs.nixlore.dev> <354314.patch.eeed64041938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354314#discussion_r1833339534
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/30.json b/pkgs/servers/nextcloud/packages/30.json
> @@ -139,6 +139,16 @@
>        "agpl"
>      ]
>    },
> +  "maps": {
> +    "hash": "sha256-Rsg+26VNEX4lAHESfWQgbxvsAO/krvrml8pqBGfDXts=",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.5.0-1-nightly/maps-1.5.0-1-nightly.tar.gz",

Argh right, I remember there was an issue here...
Will add to my todolist (expect high latency though).

In the meantime, what do the other maintainers thinK? Ship it or manually exclude it?
