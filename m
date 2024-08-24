From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.aw-watcher-vim: init at 2023-10-09
Date: Sat, 24 Aug 2024 11:09:05 +0000
Message-ID: <321472.rc1729938960@nixpkgs.nixlore.dev>
In-Reply-To: <321472.rc1729937961@nixpkgs.nixlore.dev>
References: <321472@nixpkgs.nixlore.dev> <321472.rc1729937961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321472#discussion_r1729938960
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -84,7 +84,7 @@
>  , # sniprun dependencies
>    bashInteractive
>  , coreutils
> -, curl
> +, curl # also aw-watcher-vim dependency

Oh okay, I've removed it then!
