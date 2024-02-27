From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: init at 0.1.0
Date: Tue, 27 Feb 2024 13:13:44 +0000
Message-ID: <290344.rc1504210545@nixpkgs.nixlore.dev>
In-Reply-To: <290344.rc1503937849@nixpkgs.nixlore.dev>
References: <290344@nixpkgs.nixlore.dev> <290344.rc1503937849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290344#discussion_r1504210545
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    cairo
> +    expat
> +    fribidi

I don't think they are necessary. In fact, upstream does not require these dependencies and seems to build fine.
https://github.com/hyprwm/hyprlock?tab=readme-ov-file#deps
https://github.com/hyprwm/hyprlock/blob/fd8b81aec8b013ba1e9102b97f6d40b560e51015/nix/default.nix#L28-L39
