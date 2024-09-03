From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Tue, 03 Sep 2024 07:40:40 +0000
Message-ID: <328634.rc1741581103@nixpkgs.nixlore.dev>
In-Reply-To: <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev> <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#discussion_r1741581103
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
> @@ -0,0 +1,38 @@
> +{
> +  php,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +
> +php.buildComposerProject2 (finalAttrs: {

Please don't use the version 2 of the builder, we have some instability issues with it that needs to be investigated. I would not recommend it yet.
