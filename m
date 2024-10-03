From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Thu, 03 Oct 2024 06:44:17 +0000
Message-ID: <345996.rc1785708341@nixpkgs.nixlore.dev>
In-Reply-To: <345996.rc1785243095@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.rc1785243095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785708341
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> +{ pkgs }:
> +let
> +  vgpkgs = import (pkgs.fetchFromGitHub {

Thank you, I didn't quite know how to approach this issue. I know the exact version of the dependencies (before the breaking API changes that made them unusuable for the original vanguards code), should I repackage them as separate, ancillary derivations?
