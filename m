From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Fri, 19 Jul 2024 20:00:43 +0000
Message-ID: <322593.rc1684923799@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1684922451@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1684922451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1684923799
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    openstackclient
> +    os-client-config
> +  ];
> +
> +  nativeCheckInputs = [
> +    hacking
> +    oslotest
> +    oslo-log

osprofiler is also a required python dependency needed for the tests
But looks like there is no package for it in NixOS: https://opendev.org/openstack/python-neutronclient/src/branch/master/test-requirements.txt#L8
