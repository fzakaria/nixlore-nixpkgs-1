From: "schnow265" <schnow265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 3.1.1
Date: Wed, 21 Aug 2024 15:21:58 +0000
Message-ID: <333514.rc1725288757@nixpkgs.nixlore.dev>
In-Reply-To: <333514.rc1723093817@nixpkgs.nixlore.dev>
References: <333514@nixpkgs.nixlore.dev> <333514.rc1723093817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333514#discussion_r1725288757
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  appimageTools,
> +  fetchurl,
> +  lib,
> +}:
> +let
> +  pname = "ente-auth";
> +  version = "3.0.18-beta.2";

Yes, as when I made this PR ``3.0.18-beta.2`` was the latest available version.
