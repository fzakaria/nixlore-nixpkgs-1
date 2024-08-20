From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Tue, 20 Aug 2024 19:26:32 +0000
Message-ID: <336137.rc1723875079@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1723875079
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -30,11 +30,6 @@
>  
>  log = logging.getLogger("vim-updater")
>  
> -sh = logging.StreamHandler()
> -formatter = logging.Formatter("%(name)s:%(levelname)s: %(message)s")
> -sh.setFormatter(formatter)
> -log.addHandler(sh)

This is unnecessary with `logging.basicConf` in the main file
