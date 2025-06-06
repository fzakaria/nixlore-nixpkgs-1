From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Fri, 06 Jun 2025 01:50:38 +0000
Message-ID: <379434.rc2131307851@nixpkgs.nixlore.dev>
In-Reply-To: <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev> <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#discussion_r2131307851
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pyyaml,
> +  setuptools,
> +  webtest,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "devpi-ldap";
> +  version = "2.1.1-unstable-2023-11-28";

```suggestion
  version = "2.1.1-unstable-2023-11-28";
  pyproject = true;
```
