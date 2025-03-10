From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Mon, 10 Mar 2025 02:18:40 +0000
Message-ID: <387888.rc1986514698@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc1986442087@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc1986442087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1986514698
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pkgs.pkg-config
> +  ];
> +
> +  buildInputs = [
> +    pkgs.libudev-zero
> +  ];
> +
> +  doCheck = false;

Always do checks. Build speed is irrelevant because hydra provides a binary cache.
