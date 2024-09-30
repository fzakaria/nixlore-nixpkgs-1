From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespeed-{go,rust},nixos/librespeed: init
Date: Mon, 30 Sep 2024 13:08:33 +0000
Message-ID: <345505.rc1781100611@nixpkgs.nixlore.dev>
In-Reply-To: <345505.patch.3df910e88d0f@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev> <345505.patch.3df910e88d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505#discussion_r1781100611
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librespeed-go/package.nix b/pkgs/by-name/li/librespeed-go/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    cp -r web/assets $out/
> +  '';
> +
> +  meta = {
> +    description = "A very lightweight speed test implementation in Go.";

This is a silly nixpkgs thing but descriptions aren't supposed to end in `.`  https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
