From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keycloak: 24.0.5 -> 25.0.1
Date: Mon, 10 Jun 2024 22:18:31 +0000
Message-ID: <318814.rc1633901605@nixpkgs.nixlore.dev>
In-Reply-To: <318814.rc1633527463@nixpkgs.nixlore.dev>
References: <318814@nixpkgs.nixlore.dev> <318814.rc1633527463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318814#discussion_r1633901605
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -340,16 +339,13 @@ in
>                '';
>              };
>  
> -            hostname-strict-backchannel = mkOption {

Done
