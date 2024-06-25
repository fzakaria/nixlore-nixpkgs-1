From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Tue, 25 Jun 2024 13:39:43 +0000
Message-ID: <322396.rc1652844839@nixpkgs.nixlore.dev>
In-Reply-To: <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev> <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#discussion_r1652844839
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    clang
> +  ];
> +
> +  runtimeDependencies = [
> +    xwayland
> +  ];

Can be dropped, should not be needed.
