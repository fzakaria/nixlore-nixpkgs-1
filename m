From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Thu, 01 Jan 2026 18:11:00 +0000
Message-ID: <416567.rc2656529496@nixpkgs.nixlore.dev>
In-Reply-To: <416567.patch.04c2037a7799@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev> <416567.patch.04c2037a7799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#discussion_r2656529496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-wayland-extra/default.nix b/pkgs/development/python-modules/python-wayland-extra/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python_wayland_extra";
> +  version = "0.7.0";
> +
> +  src = fetchPypi {
> +    inherit version pname;

```suggestion
  pname = "python-wayland-extra";
  version = "0.7.0";
  pyproject = true;

  src = fetchPypi {
    inherit version;
    pname = "python_wayland_extra";
```
