From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Thu, 03 Oct 2024 09:10:58 +0000
Message-ID: <345996.rc1785891899@nixpkgs.nixlore.dev>
In-Reply-To: <345996.rc1785243095@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.rc1785243095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785891899
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> +{ pkgs }:
> +let
> +  vgpkgs = import (pkgs.fetchFromGitHub {

Issues with ipaddress that made me use an older nixpkgs version:

"ipadress has been removed because it is no longer required since python 2.7"
