From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 19:38:43 +0000
Message-ID: <388091.rc1986141078@nixpkgs.nixlore.dev>
In-Reply-To: <388091.rc1986071576@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.rc1986071576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986141078
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308193843.bLsmay219B6vk6B-GIslb_3bxT2slrlWfLD4TBJYZUo@z>

> diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    meson
> +    ninja
> +    doxygen
> +  ];
> +
> +  doCheck = true;
> +
> +  enableParallelBuilding = true;

My bad, parallel building is enabled by default.
