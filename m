From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: Init at unstable-2023-10-31
Date: Tue, 31 Oct 2023 16:44:38 +0000
Message-ID: <264517.rc1377888546@nixpkgs.nixlore.dev>
In-Reply-To: <264517.patch.36cb7ec2ce77@nixpkgs.nixlore.dev>
References: <264517@nixpkgs.nixlore.dev> <264517.patch.36cb7ec2ce77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264517#discussion_r1377888546
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/niri/default.nix b/pkgs/applications/window-managers/niri/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mesa # libgbm
> +  ];
> +
> +  meta = with lib; {
> +    description = "A scrollable-tiling Wayland compositor";
> +    homepage = "https://github.com/YaLTeR/niri";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

You need to add yourself as a maintainer https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
