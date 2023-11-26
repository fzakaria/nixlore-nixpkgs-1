From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x2goserver: Support sudo-rs
Date: Sun, 26 Nov 2023 20:37:42 +0000
Message-ID: <265730.rc1405473444@nixpkgs.nixlore.dev>
In-Reply-To: <265730.patch.6f28ce985605@nixpkgs.nixlore.dev>
References: <265730@nixpkgs.nixlore.dev> <265730.patch.6f28ce985605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265730#discussion_r1405473444
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
> @@ -160,5 +160,8 @@ in {
>      security.sudo.extraConfig = ''
>        Defaults  env_keep+=QT_GRAPHICSSYSTEM
>      '';
> +    security.sudo-rs.extraConfig = ''
> +      Defaults  env_keep+=QT_GRAPHICSSYSTEM

does sudo-rs support env_keep? will this error?
