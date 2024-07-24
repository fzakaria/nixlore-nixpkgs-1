From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Wed, 24 Jul 2024 05:45:30 +0000
Message-ID: <322593.rc1689170401@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1688616717@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1688616717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1689170401
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
> @@ -0,0 +1,97 @@
> +{ lib

I have followed the [requirements.txt](https://opendev.org/openstack/python-octaviaclient/src/branch/master/requirements.txt#L11) of octaviaclient. 

I do not have checked octaviaclient but it may use some old bindings performed by the neutron client

I will check this day
