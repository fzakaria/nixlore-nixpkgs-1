From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sheep_net: init
Date: Tue, 15 Jul 2025 17:56:15 +0000
Message-ID: <423744.rc2208229872@nixpkgs.nixlore.dev>
In-Reply-To: <423744.rc2208010798@nixpkgs.nixlore.dev>
References: <423744@nixpkgs.nixlore.dev> <423744.rc2208010798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423744#discussion_r2208229872
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sheep-net/default.nix b/pkgs/os-specific/linux/sheep-net/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> +  ];
> +
> +  patches = [
> +    ./module_init.patch
> +  ];
> +
> +  installPhase = ''

I keep making this mistake, a linter/formatter should exist to catch this at this point
