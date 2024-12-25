From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icmptx: init at 0.2-unstable-2023-11-07
Date: Wed, 25 Dec 2024 14:24:52 +0000
Message-ID: <357574.rc1897386489@nixpkgs.nixlore.dev>
In-Reply-To: <357574.rc1895168419@nixpkgs.nixlore.dev>
References: <357574@nixpkgs.nixlore.dev> <357574.rc1895168419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357574#discussion_r1897386489
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icmptx.nix b/nixos/modules/services/networking/icmptx.nix
> @@ -0,0 +1,199 @@
> [...]
> +{
> +  options = {
> +    services.icmptx =
> +      let
> +        commonOptions = {
> +          tun = lib.mkOption {
> +            type = lib.types.str;
> +            default = "tun0";

I added this option in case changing the name becomes possible in the future.
