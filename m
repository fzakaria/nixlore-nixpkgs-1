From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:23:42 +0000
Message-ID: <370254.rc1900985626@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900960860@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900960860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900985626
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/package.nix b/pkgs/by-name/al/alphafold3/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      });
> +    };
> +  };
> +  libcifpp' = libcifpp.override { downloadCCDFile = true; };
> +in
> +python.pkgs.buildPythonApplication {
> +  pname = "alphafold3";
> +  version = "3.0.0-unstable-2024-12-20";

[90 commits](https://github.com/google-deepmind/alphafold3/compare/v3.0.0...b380a7c085a5eeea5117d2bd43c121e9a6e0df64) have been added.
I don't expect any new releases since deepmind is developing it.
