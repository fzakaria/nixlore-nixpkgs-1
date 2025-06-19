From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Thu, 19 Jun 2025 15:53:40 +0000
Message-ID: <417857.rc2157315136@nixpkgs.nixlore.dev>
In-Reply-To: <417857.rc2155044712@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.rc2155044712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2157315136
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace test/test_qr.cpp \
> +      --replace 'TEST(xtest_extended,' 'TEST(DISABLED_xtest_extended,'
> +  '';
> +  doCheck = true;
> +  checkTarget = "test_xtensor_blas";
> +  checkPhase = ''
> +    test/$checkTarget
> +  '';

Alright, I've never used ctest before so I have no idea what it can or cannot do.
