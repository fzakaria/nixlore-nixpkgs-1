From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Wed, 13 Mar 2024 09:11:34 +0000
Message-ID: <291462.rc1522811839@nixpkgs.nixlore.dev>
In-Reply-To: <291462.patch.d8303e30f5b2@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev> <291462.patch.d8303e30f5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#discussion_r1522811839
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    click
> +    numpy
> +    onnxruntime
> +    python-dotenv
> +    tabulate
> +    tqdm
> +  ];
> +

we should consider adding version test, it would catch issues like magika not runing with python 3.11

https://nixos.org/manual/nixpkgs/stable/#tester-testVersion

this doens't need to happen part of this PR
