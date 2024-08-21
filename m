From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 01:27:15 +0000
Message-ID: <336137.rc1724164376@nixpkgs.nixlore.dev>
In-Reply-To: <336137.patch.3c2cc3049dc3@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.patch.3c2cc3049dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724164376
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/update.py b/pkgs/applications/editors/kakoune/plugins/update.py
> @@ -21,30 +21,40 @@
>  )
>  import pluginupdate
> 
> -GET_PLUGINS = f"""(with import <localpkgs> {{}};
> +GET_PLUGINS = f"""with import <localpkgs> {{ }};

This is the broken updater?
