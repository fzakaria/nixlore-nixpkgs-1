From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 10:48:59 +0000
Message-ID: <320189.rc1672052404@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1671997582@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1671997582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672052404
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    scipy
> +    semver
> +    setuptools
> +    reprint
> +    verilogae
> +  ];
> +
> +  nativeBuildInputs = [ pytest ];

Yes, I used that initially but got the error 'pytest not installed' So I figured it was okay to enable for the build environment only which was successful.
