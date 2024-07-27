From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sat, 27 Jul 2024 20:42:24 +0000
Message-ID: <324127.rc1694015525@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.9d834dc4ecd4@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.9d834dc4ecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1694015525
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
> @@ -0,0 +1,51 @@
> +import ../make-test-python.nix (
> +  { pkgs, ... }:
> +  {
> +    name = "immich-nixos";
> +
> +    nodes.machine =
> +      { self, pkgs, ... }:

definition `self` is not used
