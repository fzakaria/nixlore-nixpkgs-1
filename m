From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.customtkinter: init at 5.2.2
Date: Mon, 03 Jun 2024 20:29:07 +0000
Message-ID: <306344.rc1625013968@nixpkgs.nixlore.dev>
In-Reply-To: <306344.rc1592442957@nixpkgs.nixlore.dev>
References: <306344@nixpkgs.nixlore.dev> <306344.rc1592442957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306344#discussion_r1625013968
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-/Y2zuvqWHJgu5gMNuoC0wuJYWGMHVrUTmG2xkRPY0gc=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools wheel ];
> +  buildInputs = [ tkinter ];
> +  propagatedBuildInputs = [ darkdetect ];
> +
> +  doCheck = false;

Okay, to clarify, I meant in the context of the `fetchPypi` as there are no tests that come from the PyPI.

If necessary, I could try packaging it from the source and include the tests?
