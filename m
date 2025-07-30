From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Wed, 30 Jul 2025 23:59:48 +0000
Message-ID: <424306.rc2244080023@nixpkgs.nixlore.dev>
In-Reply-To: <424306.rc2241657664@nixpkgs.nixlore.dev>
References: <424306@nixpkgs.nixlore.dev> <424306.rc2241657664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424306#discussion_r2244080023
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/genei-fonts/default.nix b/pkgs/data/fonts/genei-fonts/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +      version = "1.1a";
> +      url = "https://okoneya.jp/font/GenEiGothicAll-1.1a.zip";
> +      hash = "sha256-Vgk3XTHNYxYxtBtuRWqs7t/hGjPGcRUquV4sB/N6JFc=";
> +    };
> +    gothickl = {
> +      version = "1.3";
> +      url = "https://okoneya.jp/font/GenEiGothicKL-1.3.zip";
> +      hash = "sha256-1YpFMjd6NFR0lv8GkJv78T+Uxw/sgekyHFCAHBWV10c=";

You are right, but the versioning rules are messed up, so I had to right click and copy the link for each font, in which case this is easier. But I can definitely fix this.
