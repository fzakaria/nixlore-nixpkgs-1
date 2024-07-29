From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Mon, 29 Jul 2024 19:08:27 +0000
Message-ID: <322593.c2256699261@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#issuecomment-2256699261
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please add `python-neutronclient` and `python-octaviaclient` to `passthru.optional-dependencies.cli-plugins` in the pkgs/development/python-modules/python-openstackclient/default.nix file, please? :)
> 

Done !

> If you add your 2 new OpenStack CLI plugin packages inside this list, it will build the `openstackclient-full` package with your new packages which is the OpenStack Client with all the CLI plugins enabled.

That's a very cool addition ! :smile:
