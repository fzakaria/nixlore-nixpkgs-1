From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 18:22:02 +0000
Message-ID: <356826.rc1852648597@nixpkgs.nixlore.dev>
In-Reply-To: <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1852648597
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    owner = "abdenasser";
> +    repo = "neohtop";
> +    rev = "v${version}";
> +    hash = "sha256-23r/oBR4zWmeSVa5QaJ2wJOwzwmqYVhMKOpaEABP7Qs=";
> +  };
> +  buildInputs = [
> +    openssl
> +  ];

This file, in general, needs a lot more spaces between attributes to better group things that are related (e.g. `cargoRoot` and `cargoLock` put together, separated from `npmDeps`). Right now it is really chaotic and hard to navigate
