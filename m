From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 11:46:45 +0000
Message-ID: <320189.rc1672124681@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.57c14391237b@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.57c14391237b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672124681
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "reprint";
> +  version = "0.6.0";
> +  src = fetchurl {
> +    url =
> +      "https://files.pythonhosted.org/packages/ab/30/a742e69e37d4148dfa89acb6aa2a82ea298d1dfea02c6e9b2a43d4ed1065/reprint-0.6.0-py2.py3-none-any.whl";
> +    sha256 = "DrxNwhrvyBAgXz/MIXg+qRu5YpKoUAZjSC6GSYm/9U0=";

```
$ nix hash to-sri --type sha256 'DrxNwhrvyBAgXz/MIXg+qRu5YpKoUAZjSC6GSYm/9U0='
sha256-DrxNwhrvyBAgXz/MIXg+qRu5YpKoUAZjSC6GSYm/9U0=
```
prefer SRI hash here, i.e. `hash = "sha...";`
