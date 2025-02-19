From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Wed, 19 Feb 2025 18:00:20 +0000
Message-ID: <373425.rc1962143132@nixpkgs.nixlore.dev>
In-Reply-To: <373425.patch.a73201e9724d@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev> <373425.patch.a73201e9724d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#discussion_r1962143132
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    bpf-linker
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  doCheck = false;

Eventually, here too.
