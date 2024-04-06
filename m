From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sat, 06 Apr 2024 10:15:53 +0000
Message-ID: <302057.rc1554561967@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.72fd7cc73739@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.72fd7cc73739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1554561967
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdb-pt-dump/default.nix b/pkgs/development/python-modules/gdb-pt-dump/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "gdb-pt-dump";
> +    rev = "50227bda0b6332e94027f811a15879588de6d5cb";
> +    hash = "sha256-yiP3KY1oDwhy9DmNQEht/ryys9vpgkFS+EJcSA6R+cI=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "pt" ];

in next release we will use here: `pt_gdb` and `pt`
