From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sat, 21 Dec 2024 16:01:56 +0000
Message-ID: <323382.rc1894650683@nixpkgs.nixlore.dev>
In-Reply-To: <323382.rc1864967458@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.rc1864967458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1894650683
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # https://github.com/NixOS/nixpkgs/issues/255262
> +  preCheck = ''
> +    rm -r mozjpeg_lossless_optimization
> +  '';
> +
> +  build-system = [ setuptools ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

All python packages have an update script automatically added.
