From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Mon, 20 May 2024 17:43:57 +0000
Message-ID: <310701.rc1607071215@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1605124568@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1605124568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1607071215
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "zotify-dev";
> +    repo = "zotify";
> +    # repository has no version tags
> +    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";
> +    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];

Sorry I wasn't more precise: https://github.com/NixOS/nixpkgs/commit/70aa345bec1135ea9524cd893aea1f6e3dd82387
