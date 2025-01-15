From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 15 Jan 2025 15:46:13 +0000
Message-ID: <265771.rc1916889605@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1916884736@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1916884736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1916889605
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,168 @@
> [...]
> +  glib-networking,
> +  gst_all_1,
> +  libayatana-appindicator,
> +  nodejs,
> +  openssl,
> +  pkg-config,
> +  yq-go,
> +  pnpm,

isn't it backwards compatible?
