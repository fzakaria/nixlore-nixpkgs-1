From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Mon, 04 Mar 2024 22:34:33 +0000
Message-ID: <278981.rc1511884273@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1511884273
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
> @@ -0,0 +1,105 @@
> [...]
> +      default = { };
> +      description = mdDoc ''
> +        Configuration for MollySocket. Available options are listed
> +        [here](https://github.com/mollyim/mollysocket#configuration).
> +      '';
> +      type = types.submodule {
> +        freeformType = format.type;
> +        options = {

We should probably also expose an option for `RUST_LOG`, but thats just a minor nit pick
