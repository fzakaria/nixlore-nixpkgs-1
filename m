From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kernels: init at 0.6.2
Date: Tue, 01 Jul 2025 22:46:07 +0000
Message-ID: <421304.rc2178687752@nixpkgs.nixlore.dev>
In-Reply-To: <421304.patch.a48bbdf64d75@nixpkgs.nixlore.dev>
References: <421304@nixpkgs.nixlore.dev> <421304.patch.a48bbdf64d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421304#discussion_r2178687752
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    huggingface-hub
> +  ];
> +
> +  # Tests require pervasive internet access
> +  doCheck = false;
> +
> +  # Module import will attempt to create a cache directory
> +  postFixup = "export HF_MODULES_CACHE=$TMPDIR";

Thanks for your time. I checked this a bit more, i guess build process doesnt raise any problems without this flag. What do you think?
