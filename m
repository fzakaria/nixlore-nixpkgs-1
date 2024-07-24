From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Wed, 24 Jul 2024 05:48:14 +0000
Message-ID: <322593.rc1689172410@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1684574542@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1684574542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1689172410
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-q8OKNR+MAG009+5fP2SN5ePs9kVcxdds/YidKRzfP04=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [
> +    glanceclient
> +  ];

Thanks for the explanation. I'm gonna update the MR then
