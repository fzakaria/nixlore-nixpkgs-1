From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastmri: init at 0.3.0
Date: Sat, 11 Jan 2025 09:34:40 +0000
Message-ID: <372506.rc1911947025@nixpkgs.nixlore.dev>
In-Reply-To: <372506.rc1911897182@nixpkgs.nixlore.dev>
References: <372506@nixpkgs.nixlore.dev> <372506.rc1911897182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372506#discussion_r1911947025
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # much older version of pytorch-lightning is used
> +    "tests/test_modules.py"
> +  ];
> +
> +  pythonImportsCheck = [ "fastmri" ];
> +
> +  meta = {
> +    description = "A large-scale dataset of both raw MRI measurements and clinical MRI images.";

Ah thank you, added an explanation of my own
