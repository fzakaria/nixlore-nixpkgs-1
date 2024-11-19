From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:59:48 +0000
Message-ID: <355563.rc1848731506@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.13430037575c@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.13430037575c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848731506
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zilliandomizer/default.nix b/pkgs/development/python-modules/zilliandomizer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "beauxq";
> +    repo = "zilliandomizer";
> +    rev = "v${version}";
> +    hash = "sha256-CRcvQ0RoaIOwfF1DFDah8sDx76USMZFyl/AVd6H3/rc=";
> +  };
> +
> +  build-system = [ setuptools-scm ];
> +

```suggestion

  optional-dependencies = {
    testing = [
      pytest
      pytest-cov-stub
      mypy
      flake8
      tox
    ];
  };

```
