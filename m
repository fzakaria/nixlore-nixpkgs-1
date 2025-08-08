From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fr24feed: init at 1.0.48-0
Date: Fri, 08 Aug 2025 06:49:39 +0000
Message-ID: <400463.rc2262088096@nixpkgs.nixlore.dev>
In-Reply-To: <400463.patch.e9e456597cbd@nixpkgs.nixlore.dev>
References: <400463@nixpkgs.nixlore.dev> <400463.patch.e9e456597cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400463#discussion_r2262088096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fr24feed/package.nix b/pkgs/by-name/fr/fr24feed/package.nix
> @@ -0,0 +1,124 @@
> +{
> +  fetchurl,
> +  lib,
> +  stdenv,

Use `stdenvNoCC` instead
