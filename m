From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:26:29 +0000
Message-ID: <370254.rc1900988439@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900962754@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900962754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900988439
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/package.nix b/pkgs/by-name/al/alphafold3/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  postFixup = ''
> +    $out/bin/build_data
> +  '';
> +
> +  pythonImportsCheck = [ "alphafold3" ];
> +
> +  # there are some tests, but they are difficult to run

They do not use pytest and require a parameter file that cannot be shared to run the test.
