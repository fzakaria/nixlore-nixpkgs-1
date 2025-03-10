From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Mon, 10 Mar 2025 01:52:16 +0000
Message-ID: <387888.rc1986501705@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc1986442087@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc1986442087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1986501705
X-GitHub-Login: izelnakri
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

I just wanted to speed up package builds/re-installations. Would it not speed up the builds?
