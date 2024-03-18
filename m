From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mycelium: init
Date: Mon, 18 Mar 2024 16:50:39 +0000
Message-ID: <296949.rc1528916514@nixpkgs.nixlore.dev>
In-Reply-To: <296949.rc1528913275@nixpkgs.nixlore.dev>
References: <296949@nixpkgs.nixlore.dev> <296949.rc1528913275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296949#discussion_r1528916514
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mycelium.nix b/nixos/modules/services/networking/mycelium.nix
> @@ -0,0 +1,119 @@
> [...]
> +  cfg = config.services.mycelium;
> +in
> +{
> +  options.services.mycelium = {
> +    enable = lib.mkEnableOption "mycelium network";
> +    peers = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = "List of peers to connect to";

wouldn't that be better in the option where we add the hosted peers?
