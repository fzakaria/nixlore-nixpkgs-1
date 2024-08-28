From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Wed, 28 Aug 2024 10:01:11 +0000
Message-ID: <328634.rc1734374281@nixpkgs.nixlore.dev>
In-Reply-To: <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev> <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#discussion_r1734374281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
> @@ -0,0 +1,26 @@
> +{
> +  php,
> +  fetchFromGitHub,
> +}:
> +
> +php.buildComposerProject (finalAttrs: {
> +  pname = "hmr_enabler";
> +  version = "0+unstable-2024-08-24";

```suggestion
  pname = "hmr-enabler";
  version = "0-unstable-2024-08-24";
```
