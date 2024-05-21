From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Tue, 21 May 2024 08:00:20 +0000
Message-ID: <312866.rc1607825036@nixpkgs.nixlore.dev>
In-Reply-To: <312866.patch.7f233a76275c@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev> <312866.patch.7f233a76275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1607825036
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-documents/default.nix b/pkgs/development/python-modules/netbox-documents/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, drf-extra-fields
> +, netbox
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "netbox-documents";
> +  version = "0.6.3";
> +  format = "pyproject";

Dunno why `format` doesn't generate a warning for new derivations yet, but we should all use `pyproject = true;` now
```suggestion
  pyproject = true;
```
