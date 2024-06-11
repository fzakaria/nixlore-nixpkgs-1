From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add nginx config
Date: Tue, 11 Jun 2024 06:11:45 +0000
Message-ID: <313017.rc1634251323@nixpkgs.nixlore.dev>
In-Reply-To: <313017.patch.8f689b1330b3@nixpkgs.nixlore.dev>
References: <313017@nixpkgs.nixlore.dev> <313017.patch.8f689b1330b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313017#discussion_r1634251323
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -462,6 +462,22 @@ in {
>        isSystemUser = true;
>      };
>  
> +    services.nginx = {
> +      enable = true;

This needs to be optional - I don't use nginx, and the web server I do use sits on a separate VM to headscale.
