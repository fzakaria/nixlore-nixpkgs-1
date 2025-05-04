From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 17:02:45 +0000
Message-ID: <403889.rc2072663706@nixpkgs.nixlore.dev>
In-Reply-To: <403889.rc2072654776@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.rc2072654776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072663706
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,82 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  patchelf,
> +  libgcc,
> +  versionCheckHook,

Sure, let's remove them. Thanks for review and help!
