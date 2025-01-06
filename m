From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowfi: init at 1.5.3
Date: Mon, 06 Jan 2025 17:40:51 +0000
Message-ID: <371342.rc1904448558@nixpkgs.nixlore.dev>
In-Reply-To: <371342.patch.6fb189919b40@nixpkgs.nixlore.dev>
References: <371342@nixpkgs.nixlore.dev> <371342.patch.6fb189919b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371342#discussion_r1904448558
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lowfi/package.nix b/pkgs/by-name/lo/lowfi/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      alsa-lib
> +    ];
> +
> +  meta = {
> +    description = "An extremely simple lofi player";
> +    homepage = "https://github.com/talwat/lowfi";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

I would suggest adding yourself as a maintainer here. See https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md for details
