From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozhi: init at 0-unstable-2025-04-14
Date: Sat, 24 May 2025 23:25:43 +0000
Message-ID: <410031.rc2106021540@nixpkgs.nixlore.dev>
In-Reply-To: <410031.rc2105792901@nixpkgs.nixlore.dev>
References: <410031@nixpkgs.nixlore.dev> <410031.rc2105792901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410031#discussion_r2106021540
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozhi/package.nix b/pkgs/by-name/mo/mozhi/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitea,
> +  unstableGitUpdater,
> +}:
> +buildGoModule (finalAttrs: {

Done!
