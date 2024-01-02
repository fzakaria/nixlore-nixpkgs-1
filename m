From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sharp-aquos-rc: init at 0.4
Date: Tue, 02 Jan 2024 10:00:34 +0000
Message-ID: <278178.rc1439298673@nixpkgs.nixlore.dev>
In-Reply-To: <278178@nixpkgs.nixlore.dev>
References: <278178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278178#discussion_r1439298673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sharp_aquos_rc/default.nix b/pkgs/development/python-modules/sharp_aquos_rc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sharp_aquos_rc";
> +  version = "0.4";

```suggestion
  version = "0.4";
  pyproject = true;
```

Use the pyproject build hooks and set `nativeBuildInputs` explicitly.
