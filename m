From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 12:47:42 +0000
Message-ID: <388091.rc1986071576@nixpkgs.nixlore.dev>
In-Reply-To: <388091.patch.abec506bd89b@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.patch.abec506bd89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986071576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308124742.ni-_rEyJkPm2bJJV2DaRN4dCE06jz5yT-Uusboc147s@z>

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

Isn't meson already setting this?
