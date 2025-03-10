From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Mon, 10 Mar 2025 03:39:18 +0000
Message-ID: <387888.rc1986559985@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc1986442087@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc1986442087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1986559985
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

Thanks for the good explanation @ethancedwards8 ! I guess I've worried about this because I've been cross-compiling an image for my Raspberry Pi, then these tests do run, however I suppose thats a good thing, as I assume there is no way to differentiate between a Hydra build and a cross-compilation build on local. Let me know if there is anything else needed for your approval of this PR ;) Thank you!
