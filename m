From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Sun, 08 Dec 2024 20:03:00 +0000
Message-ID: <355505.rc1875032495@nixpkgs.nixlore.dev>
In-Reply-To: <355505.rc1859271645@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.rc1859271645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1875032495
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  newScope,
> +  reposilite,
> +}:
> +lib.makeScope newScope (

@artturin oh, my apologies! stuff seemed to be working fine when i tested with nix-build -A, i hope this isn't too big of an issue
