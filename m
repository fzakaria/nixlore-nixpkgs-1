From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 10:55:32 +0000
Message-ID: <320189.rc1672059789@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1672013650@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1672013650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672059789
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "verilogae";
> +  version = "1.0.0";
> +  src = fetchurl {
> +    url =
> +      "https://files.pythonhosted.org/packages/aa/a6/9daea00745844faba44c2917c66838adfc315269f38518ecca49e6eb5fb5/verilogae-1.0.0-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
> +    sha256 = "QsEVq/4c44xCkovOhXOj8Zh6rp4Ipq+NGjbTW25Fd6E=";
> +  };

As previously mentioned there were issues using fetchPypi I can try with source repo if that's preferred.
