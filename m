From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 08:45:58 +0000
Message-ID: <291245.rc1528086120@nixpkgs.nixlore.dev>
In-Reply-To: <291245.patch.b7f2456a072c@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.patch.b7f2456a072c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1528086120
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  pythonRelaxDeps = [ "pycardano" "rply" ];
> +
> +  pythonImportsCheck = [ "uplc" ];
> +
> +  meta = with lib; {
> +    description = "A simple pythonic programming language for Smart Contracts on Cardano";

This feels like it might be the wrong description? Potential copy-pasta? :slightly_smiling_face:
