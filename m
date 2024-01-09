From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netop: init at 0.1.4
Date: Tue, 09 Jan 2024 22:11:14 +0000
Message-ID: <278344.rc1446674730@nixpkgs.nixlore.dev>
In-Reply-To: <278344.rc1439876964@nixpkgs.nixlore.dev>
References: <278344@nixpkgs.nixlore.dev> <278344.rc1439876964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278344#discussion_r1446674730
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Rnp2VNAi8BNbKqkGFoYUb4C5db5BS1P1cqpWlroTmdQ=";
> +  };
> +
> +  LIBPCAP_LIBDIR = lib.makeLibraryPath [ libpcap ];
> +  LIBPCAP_VER = libpcap.version;
> +
> +  cargoSha256 = "5vbv4w17DdaTKuF3vQOfv74I8hp2Zpsp40ZlF08qWlc=";

I guess I can, but I'd have to prefix it with sha256- then. Out of curiosity, why is this preferred? According to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md both forms are accepted to nixpkgs.
