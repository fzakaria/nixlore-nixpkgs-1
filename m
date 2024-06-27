From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:14:44 +0000
Message-ID: <322815.rc1656951332@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656951332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +          Path to the data dir fedimintd will use to store its data.
> +          Note that due to using the DynamicUser feature of systemd, this value should not be changed
> +          and is set to be read only.
> +        '';
> +      };
> +
> +      nginx = {
> +        enable = mkEnableOption "fedimint";

We should probably change the description here to `Wether to configure nginx for fedimint` or similar
