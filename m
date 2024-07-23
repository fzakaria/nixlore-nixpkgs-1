From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Tue, 23 Jul 2024 08:07:33 +0000
Message-ID: <322593.rc1687618983@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1684573859@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1684573859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1687618983
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "os-client-config";
> +  version = "2.1.0";
> +  pyproject = true;
> +
> +

Thanks your big review !  
I am sorry you have to go through all of these files and found a lot because I forgot to push the latest commits I have done for this MR !
