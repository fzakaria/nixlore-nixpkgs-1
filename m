From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.json-stream: 2.3.2 -> 2.3.3
Date: Sat, 01 Feb 2025 16:33:18 +0000
Message-ID: <373396.rc1938302609@nixpkgs.nixlore.dev>
In-Reply-To: <373396.rc1913338905@nixpkgs.nixlore.dev>
References: <373396@nixpkgs.nixlore.dev> <373396.rc1913338905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373396#discussion_r1938302609
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-stream/default.nix b/pkgs/development/python-modules/json-stream/default.nix
> @@ -13,24 +14,27 @@
> [...]
> +    inherit version;
> +    hash = "sha256-iURExowzEXSSZ2PiJPs0t+0/kHSdHBZa/Q9ZMCB1NMQ=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];

No, it's not.
