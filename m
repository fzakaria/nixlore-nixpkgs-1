From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Sun, 25 Aug 2024 21:41:48 +0000
Message-ID: <322593.rc1730435501@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.3b9b9b38d7f8@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.3b9b9b38d7f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1730435501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-V4N7YgWBsTREouIFZHddT8c+/2fHiIr5mUftWC/lFLA=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    netaddr

We should add oslo-utils, too. In the next version we also need some others https://opendev.org/openstack/osprofiler/src/tag/4.1.0/requirements.txt
