From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 25 Jul 2024 07:22:57 +0000
Message-ID: <322593.rc1690952587@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1688616717@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1688616717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1690952587
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
> @@ -0,0 +1,97 @@
> +{ lib

neutronclient is still used for the bindings in octaviaclient.  
There are calls in order to list networks, subnets, ports and qos policies on load balancers
https://opendev.org/openstack/python-octaviaclient/src/branch/master/octaviaclient/osc/v2/utils.py#L192
