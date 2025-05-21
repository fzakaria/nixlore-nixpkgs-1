From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 17:44:36 +0000
Message-ID: <404891.rc2100845608@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.3c20fdf1f837@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.3c20fdf1f837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100845608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -r assets $out
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "OpenCloud - IDP Web UI";
> +    homepage = "https://github.com/opencloud-eu/opencloud";
> +    changelog = "https://github.com/opencloud-eu/opencloud/blob/v${finalAttrs.src.rev}/CHANGELOG.md";

This will evaluate to `vrefs/tags/v2.3.0`.
