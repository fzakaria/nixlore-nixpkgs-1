From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-system-tools: init at unstable-2023-11-14
Date: Sat, 18 Nov 2023 11:11:59 +0000
Message-ID: <267507.rc1398189913@nixpkgs.nixlore.dev>
In-Reply-To: <267507.rc1393464545@nixpkgs.nixlore.dev>
References: <267507@nixpkgs.nixlore.dev> <267507.rc1393464545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267507#discussion_r1398189913
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-system-tools/package.nix b/pkgs/by-name/fr/framework-system-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    udev
> +  ];
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Upstream seems to be working on upstreaming their changes, but looks like still ongoing
https://github.com/FrameworkComputer/framework-system/blob/main/framework_lib/Cargo.toml#L61
