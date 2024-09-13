From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: 1.0.11 -> 1.1.0
Date: Fri, 13 Sep 2024 01:44:54 +0000
Message-ID: <341311.rc1758039170@nixpkgs.nixlore.dev>
In-Reply-To: <341311.patch.ebf2798150b1@nixpkgs.nixlore.dev>
References: <341311@nixpkgs.nixlore.dev> <341311.patch.ebf2798150b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341311#discussion_r1758039170
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
> @@ -18,25 +20,39 @@
>  , libglvnd
>  , libuuid
>  , libxcb
> +, harfbuzz        # libWebView.so
> +, libsoup_3       # libWebView.so
> +, webkitgtk_4_1   # libWebView.so
> +, zenity          # GT file selection dialog

please move these comments to where the inputs are used
