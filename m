From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 25 Jul 2024 08:25:55 +0000
Message-ID: <322593.rc1691049351@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.3730b2575bc3@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.3730b2575bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1691049351
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    cliff
> +    keystoneauth1
> +    python-neutronclient
> +    openstackclient
> +    osc-lib
> +    oslo-serialization
> +    oslo-utils
> +    pbr

`pbr` should go to `build-system`.
