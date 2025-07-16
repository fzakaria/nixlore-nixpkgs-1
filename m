From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: Fix cross-compilation
Date: Wed, 16 Jul 2025 16:52:37 +0000
Message-ID: <424698.rc2210965492@nixpkgs.nixlore.dev>
In-Reply-To: <424698.patch.6ff344a7d28a@nixpkgs.nixlore.dev>
References: <424698@nixpkgs.nixlore.dev> <424698.patch.6ff344a7d28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424698#discussion_r2210965492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/node_switch_to_sass.patch b/pkgs/by-name/in/invoiceplane/node_switch_to_sass.patch
> @@ -0,0 +1,3022 @@
> [...]
> +         "js-cookie": "2.2",
> +         "load-grunt-tasks": "5.1",
> +-        "node-sass": "9.0",
> +         "postcss": "8.4",
> ++        "sass": "^1.89.2",
> +         "select2": "4.1.0-rc.0",
> +         "zxcvbn": "4.4"
> +     },

Can we see if upstream reacts about this change in a few days? Maybe open a PR? it will likely very quickly collect merge conflicts but just merging this as is into nixpkgs feels kinda wrong :/
