From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencloud: fix + make consistent changelog URLs
Date: Wed, 21 May 2025 19:21:10 +0000
Message-ID: <409513.rc2101006432@nixpkgs.nixlore.dev>
In-Reply-To: <409513.patch.29382c15ee80@nixpkgs.nixlore.dev>
References: <409513@nixpkgs.nixlore.dev> <409513.patch.29382c15ee80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409513#discussion_r2101006432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
> @@ -44,7 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    meta = {
>      description = "OpenCloud - IDP Web UI";
>      homepage = "https://github.com/opencloud-eu/opencloud";
> -    changelog = "https://github.com/opencloud-eu/opencloud/blob/v${finalAttrs.src.rev}/CHANGELOG.md";
> +    changelog = "https://github.com/opencloud-eu/opencloud/blob/v${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
