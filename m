From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keycloak: 24.0.5 -> 25.0.1
Date: Sat, 22 Jun 2024 14:16:42 +0000
Message-ID: <318814.rc1649706678@nixpkgs.nixlore.dev>
In-Reply-To: <318814.patch.d10d0fc42398@nixpkgs.nixlore.dev>
References: <318814@nixpkgs.nixlore.dev> <318814.patch.d10d0fc42398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318814#discussion_r1649706678
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -340,16 +339,13 @@ in
>                '';
>              };
>  
> -            hostname-strict-backchannel = mkOption {
> +            hostname-backchannel-dynamic = mkOption {

I think you might want to add this to the 24.11 release notes.
