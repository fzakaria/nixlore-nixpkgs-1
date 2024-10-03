From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 03 Oct 2024 20:07:43 +0000
Message-ID: <322815.rc1786786801@nixpkgs.nixlore.dev>
In-Reply-To: <322815.rc1786708132@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.rc1786708132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1786786801
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,316 @@
> [...]
> +    };
> +in
> +{
> +  options = {
> +    services.fedimintd = mkOption {
> +      type = types.attrsOf (types.submodule fedimintdOpts);
> +      default = { };
> +      description = "Specification of one or more fedimintd instances.";

I'm afraid we don't have a good place to link to yet, relying on Dockerfile templates and other instructions still under development. Hopefully I can update it in the future.
