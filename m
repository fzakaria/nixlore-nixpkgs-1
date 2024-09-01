From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Sun, 01 Sep 2024 13:36:40 +0000
Message-ID: <322593.rc1740106991@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.21d76a4ff3b0@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.21d76a4ff3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1740106991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
> @@ -13,6 +13,8 @@
>    python-ironicclient,
>    python-keystoneclient,
>    python-manilaclient,
> +  python-neutronclient,
> +  python-novaclient,

novaclient is not used
