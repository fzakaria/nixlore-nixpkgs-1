From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/juicity: init
Date: Thu, 18 Apr 2024 15:23:07 +0000
Message-ID: <296972.rc1570967407@nixpkgs.nixlore.dev>
In-Reply-To: <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
References: <296972@nixpkgs.nixlore.dev> <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296972#discussion_r1570967407
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/juicity.nix b/nixos/modules/services/networking/juicity.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  options.services.juicity = {
> +    instances = mkOption {
> +      description = "list of juicity instance";
> +      type = types.listOf (types.submodule {
> +        options = {
> +          name = mkOption {

Would be better to make instances an attrset?
