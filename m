From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: 1.10.3 -> 1.11.0
Date: Thu, 28 Nov 2024 14:39:51 +0000
Message-ID: <359848.rc1862313561@nixpkgs.nixlore.dev>
In-Reply-To: <359848.rc1862304699@nixpkgs.nixlore.dev>
References: <359848@nixpkgs.nixlore.dev> <359848.rc1862304699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359848#discussion_r1862313561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    (lib.getDev libraw)

Yes indeed. It evaluates to the same derivation. I removed the `getDev`.
