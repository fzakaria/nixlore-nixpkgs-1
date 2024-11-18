From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Mon, 18 Nov 2024 08:33:42 +0000
Message-ID: <356174.rc1846083095@nixpkgs.nixlore.dev>
In-Reply-To: <356174.rc1844292814@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.rc1844292814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1846083095
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes-validate/default.nix b/pkgs/development/python-modules/kubernetes-validate/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    flake8
> +    pytest
> +    pep8-naming
> +    tox
> +    wheel
> +  ];
> +
> +  meta = with lib; {

Thank you, fixed
