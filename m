From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Mon, 28 Apr 2025 20:51:44 +0000
Message-ID: <329496.rc2064644903@nixpkgs.nixlore.dev>
In-Reply-To: <329496.r2800795593@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.r2800795593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2064644903
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs.nix b/nixos/tests/lemurs.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    nodes.machine =
> +      { pkgs, lib, ... }:
> +      {
> +
> +        users.users.alice = {
> +          isNormalUser = true;
> +          group = "alice";

why specify the group instead of leaving it default?
