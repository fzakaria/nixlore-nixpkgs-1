From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] keycloak: 25.0.6 -> 26.0.0
Date: Sat, 05 Oct 2024 12:38:49 +0000
Message-ID: <346439.rc1788580901@nixpkgs.nixlore.dev>
In-Reply-To: <346439.rc1788547731@nixpkgs.nixlore.dev>
References: <346439@nixpkgs.nixlore.dev> <346439.rc1788547731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346439#discussion_r1788580901
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -672,8 +660,8 @@ in
>                mkdir -p /run/keycloak/ssl
>                cp $CREDENTIALS_DIRECTORY/ssl_{cert,key} /run/keycloak/ssl/
>              '' + ''
> -              export KEYCLOAK_ADMIN=admin
> -              export KEYCLOAK_ADMIN_PASSWORD=${escapeShellArg cfg.initialAdminPassword}
> +              export KC_BOOTSTRAP_ADMIN_USERNAME=admin

Done
