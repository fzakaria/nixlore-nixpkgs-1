From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich-go: init at 0.13.2
Date: Sat, 13 Apr 2024 10:21:59 +0000
Message-ID: <303799.rc1563935598@nixpkgs.nixlore.dev>
In-Reply-To: <303799.patch.fc0b0bde9194@nixpkgs.nixlore.dev>
References: <303799@nixpkgs.nixlore.dev> <303799.patch.fc0b0bde9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303799#discussion_r1563935598
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -0,0 +1,47 @@
> +{ lib, buildGoModule, fetchFromGitHub, nix-update-script, testers, immich-go }:
> +buildGoModule rec {
> +  pname = "immich-go";
> +  version = "0.13.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "simulot";
> +    repo = pname;

use of pname is considered an anti-pattern https://github.com/NixOS/nixpkgs/issues/277994
