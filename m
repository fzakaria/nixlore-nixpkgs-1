From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 03 Oct 2024 18:54:25 +0000
Message-ID: <322815.rc1786708132@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1786708132
X-GitHub-Login: h7x4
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

It would probably be nice if you could add a link somewhere in the options descriptions to upstream documentation. This would probably be a good place to do it. Alternatively also for heavily domain specific options like `bitcoin.kind`, where it's not immediately obvious what would be an accepted value or not. But that's up to you :)
