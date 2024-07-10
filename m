From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 10:55:15 +0000
Message-ID: <320189.rc1672059502@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1672013275@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1672013275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672059502
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "reprint";
> +  version = "0.6.0";
> +  src = fetchurl {
> +    url =
> +      "https://files.pythonhosted.org/packages/ab/30/a742e69e37d4148dfa89acb6aa2a82ea298d1dfea02c6e9b2a43d4ed1065/reprint-0.6.0-py2.py3-none-any.whl";
> +    sha256 = "DrxNwhrvyBAgXz/MIXg+qRu5YpKoUAZjSC6GSYm/9U0=";
> +  };

As previously mentioned there were issues using `fetchPypi` I can try with source repo if that's preferred.
