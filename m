From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Mon, 16 Dec 2024 10:30:43 +0000
Message-ID: <356864.rc1886567490@nixpkgs.nixlore.dev>
In-Reply-To: <356864.rc1885689010@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.rc1885689010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1886567490
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18861,4 +18861,12 @@ with pkgs;
> [...]
> +
> +  upbound = callPackage ../by-name/up/upbound/package.nix {
> +    version-channel = "stable";
> +  };
> +
> +  upbound-main = callPackage ../by-name/up/upbound/package.nix {
> +    version-channel = "main";
> +  };

Done. Thank you for the feedback :)
