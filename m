From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Mon, 14 Apr 2025 05:17:12 +0000
Message-ID: <395855.rc2041429730@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2041424611@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2041424611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2041429730
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/default.nix b/nixos/modules/security/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +in
> +{
> +  options = {
> +    security.lsm = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [ ];
> +      description = ''
> +        A list of the LSMs to initialize.

Done
