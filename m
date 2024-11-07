From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Thu, 07 Nov 2024 03:24:49 +0000
Message-ID: <354083.rc1832000266@nixpkgs.nixlore.dev>
In-Reply-To: <354083.rc1831991900@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev> <354083.rc1831991900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#discussion_r1832000266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -116,7 +116,7 @@ in
>        description = ''
>          Configuration for Immich.
>          See <https://immich.app/docs/install/config-file/> or navigate to
> -        <https://your-immich-domain/admin/system-settings> for
> +        <https://my.immich.app/admin/system-settings> for

The whole purpose of https://my.immich.app/ is to redirect to your Immich instance.
