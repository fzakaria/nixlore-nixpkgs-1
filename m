From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Mon, 06 Jan 2025 02:02:21 +0000
Message-ID: <371277.rc1903448176@nixpkgs.nixlore.dev>
In-Reply-To: <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1903448176
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-YF6S5w/ccWM08nl9inWGbaLKJ8/ivW6c7A9Ny20fldU=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    cython
> +  ];
> +

`nativeCheckInputs = [ pytestCheckHook ]` to run tests
