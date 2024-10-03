From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.netbox-bgp: init at 0.14.0
Date: Thu, 03 Oct 2024 15:49:50 +0000
Message-ID: <312861.rc1786467883@nixpkgs.nixlore.dev>
In-Reply-To: <312861.patch.7fe0d237bf9a@nixpkgs.nixlore.dev>
References: <312861@nixpkgs.nixlore.dev> <312861.patch.7fe0d237bf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312861#discussion_r1786467883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-bgp/default.nix b/pkgs/development/python-modules/netbox-bgp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  setuptools,
> +  netbox,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "netbox-bgp";
> +  version = "0.11.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
