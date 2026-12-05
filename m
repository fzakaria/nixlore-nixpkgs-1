From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add nginx config
Date: Sat, 05 Dec 2026 19:39:44 +0000
Message-ID: <313017.rc4812965988@nixpkgs.nixlore.dev>
In-Reply-To: <313017.rc1764696891@nixpkgs.nixlore.dev>
References: <313017@nixpkgs.nixlore.dev> <313017.rc1764696891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313017#discussion_r4812965988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -462,6 +462,22 @@ in {
>        isSystemUser = true;
>      };
>  
> +    services.nginx = {

or I just procrastinated this until grpc was dropped 😂
