From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Mon, 22 Jul 2024 01:04:50 +0000
Message-ID: <326978.rc1685856511@nixpkgs.nixlore.dev>
In-Reply-To: <326978.rc1685797051@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev> <326978.rc1685797051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685856511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pycodestyle/default.nix b/pkgs/development/python-modules/pytest-pycodestyle/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "henry0312";
> +    repo = "pytest-pycodestyle";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-ODbjjAEGI1qkK4UXQA2q4Yvi53zP/vS1Ue50uCaJ4To=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ py pycodestyle ];

The suggested change is to make up for https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685722153
