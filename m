From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 14 May 2024 09:53:43 +0000
Message-ID: <305509.rc1599736059@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.b0a14018d37f@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.b0a14018d37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1599736059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2755,7 +2755,21 @@ with pkgs;
> [...]
> +            "CHANGES"
> +            "CMakeLists.txt"
> +            "libshaderc/CMakeLists.txt"
> +          ];
> +        })
> +      ];
> +    });
> +  };

IMO we should move that inside the package. Otherwise it is easily missed and forgotten.
