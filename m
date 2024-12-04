From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Wed, 04 Dec 2024 20:38:14 +0000
Message-ID: <302495.rc1870249290@nixpkgs.nixlore.dev>
In-Reply-To: <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev> <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1870249290
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.buildPlatform.isDarwin [ libiconv ];
> +
> +  buildInputs = [
> +    fontconfig
> +    libxcb
> +  ];
> +

```suggestion

  doCheck = false; # no tests

```
The tests take quite some time to compile otherwise.
