From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprnotify: init at version 0.6.2
Date: Mon, 06 May 2024 14:25:13 +0000
Message-ID: <309568.rc1591092817@nixpkgs.nixlore.dev>
In-Reply-To: <309568.rc1591064440@nixpkgs.nixlore.dev>
References: <309568@nixpkgs.nixlore.dev> <309568.rc1591064440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309568#discussion_r1591092817
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprnotify/package.nix b/pkgs/by-name/hy/hyprnotify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    alsa-lib
> +  ];
> +
> +  vendorHash = "sha256-AZDtaiSNq7em876Q9f+YeDxboqVwA8IE9dDM6zggFXs=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {

I am being yelled at when I remove that. 

EDIT: 
`error: undefined variable 'maintainers'`
