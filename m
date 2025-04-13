From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitget: init at 0.0.2
Date: Sun, 13 Apr 2025 03:03:14 +0000
Message-ID: <398168.rc2040877465@nixpkgs.nixlore.dev>
In-Reply-To: <398168.patch.65405354df65@nixpkgs.nixlore.dev>
References: <398168@nixpkgs.nixlore.dev> <398168.patch.65405354df65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398168#discussion_r2040877465
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "kitget";
> +    tag = "v${version}";
> +    hash = "sha256-qVbNyEF95kzWqXNEBdPRp3s6+tp0/j/eNBcweZUUn8o=";
> +  };
> +
> +  patches = [ ./rust-edition.patch ];
> +
> +  doCheck = false;

Why? Enable it or add a comment stating why.
