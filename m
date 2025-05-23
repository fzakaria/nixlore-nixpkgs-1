From: "gwennlbh" <gwennlbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] issurge: init at 1.2.0
Date: Fri, 23 May 2025 19:59:21 +0000
Message-ID: <410164.rc2105336796@nixpkgs.nixlore.dev>
In-Reply-To: <410164.patch.111db677c623@nixpkgs.nixlore.dev>
References: <410164@nixpkgs.nixlore.dev> <410164.patch.111db677c623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410164#discussion_r2105336796
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/issurge/package.nix b/pkgs/by-name/is/issurge/package.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  pkgs,

was this suggestion a mistake? pkgs is needed and fetchFromGithub was already there
