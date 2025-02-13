From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Thu, 13 Feb 2025 17:10:15 +0000
Message-ID: <265771.rc1954904881@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1951845258@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1951845258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1954904881
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,194 @@
> [...]
> 
>    buildInputs = [
> -    glib-networking
> +    openssl
> +    webkitgtk_4_1'
>      gst_all_1.gst-plugins-bad
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good

Done
