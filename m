From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Mon, 27 Jan 2025 12:06:40 +0000
Message-ID: <367496.rc1930422958@nixpkgs.nixlore.dev>
In-Reply-To: <367496.rc1917287578@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.rc1917287578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1930422958
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -335,8 +341,6 @@ in
>        environment = env;
>  
>        preStart = ''
> -        ln -sf ${manage} ${cfg.dataDir}/paperless-manage

If we decide to remove this, it should probably be deleted too
