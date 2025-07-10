From: "MiaFoxcat" <MiaFoxcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Thu, 10 Jul 2025 10:13:40 +0000
Message-ID: <422943.rc2197246184@nixpkgs.nixlore.dev>
In-Reply-To: <422943.rc2188463986@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.rc2188463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2197246184
X-GitHub-Login: MiaFoxcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -748,6 +791,9 @@ in
>            ${lib.optionalString (cfg.oidcAuthentication != null) ''
>              export OIDC_CLIENT_SECRET="$(head -n1 ${lib.escapeShellArg cfg.oidcAuthentication.clientSecretFile})"
>            ''}
> +          ${lib.optionalString (cfg.discordAuthentication != null) ''

https://github.com/NixOS/nixpkgs/pull/422943/files/b315a3402232d66b56c7b3bfdbbf4dbcba594b7e#r2197243195
