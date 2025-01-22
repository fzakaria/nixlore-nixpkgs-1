From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 22 Jan 2025 19:13:51 +0000
Message-ID: <265771.rc1925839393@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1847704915@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1847704915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1925839393
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,168 @@
> [...]
> +    openssl
> +    webkitgtk_4_1
>      gst_all_1.gst-plugins-bad
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good
> -    webkitgtk_4_0
> +    glib-networking
> +    libayatana-appindicator

This is still not required as we can only use it in the patch phase
