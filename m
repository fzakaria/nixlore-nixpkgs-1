From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: init at 4.0.2
Date: Wed, 14 Aug 2024 16:57:10 +0000
Message-ID: <334559.rc1717270366@nixpkgs.nixlore.dev>
In-Reply-To: <334559.patch.ef03964b9274@nixpkgs.nixlore.dev>
References: <334559@nixpkgs.nixlore.dev> <334559.patch.ef03964b9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334559#discussion_r1717270366
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ifm.nix b/nixos/modules/services/web-apps/ifm.nix
> @@ -55,24 +53,20 @@ in {
>        description = "Improved file manager, a single-file web based filemanager";
>  
>        after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

I believe this isn't needed. NixOS should bring up network automatically
