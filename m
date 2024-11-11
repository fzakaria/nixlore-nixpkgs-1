From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Mon, 11 Nov 2024 18:12:24 +0000
Message-ID: <355111.rc1837039496@nixpkgs.nixlore.dev>
In-Reply-To: <355111.rc1835895815@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.rc1835895815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1837039496
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "man"
> +  ];
> +
> +  # See https://github.com/amazonlinux/amazon-ec2-net-utils/blob/v2.5.1/GNUmakefile#L26-L37.
> +  installPhase = ''
> +    mkdir $out
> +
> +    for file in bin/*.sh; do

Nevermind, functionally this isn't any different from including a file explicitly but forgetting to fully patch it.
