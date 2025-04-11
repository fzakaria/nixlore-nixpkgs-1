From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-notification: init at 0.3.0
Date: Fri, 11 Apr 2025 22:59:37 +0000
Message-ID: <397636.rc2040390610@nixpkgs.nixlore.dev>
In-Reply-To: <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev> <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636#discussion_r2040390610
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "colcon-notification";
> +  version = "0.3.0";
> +
> +  disabled = pythonOlder "3.6";
> +

```suggestion
```
This can be removed as it is not useful at all.
