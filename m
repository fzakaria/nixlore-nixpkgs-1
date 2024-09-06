From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primme: init at 3.3-pre
Date: Fri, 06 Sep 2024 14:45:15 +0000
Message-ID: <340062.rc1747241267@nixpkgs.nixlore.dev>
In-Reply-To: <340062.patch.ca8c5b238466@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev> <340062.patch.ca8c5b238466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062#discussion_r1747241267
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primme/default.nix b/pkgs/development/python-modules/primme/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +assert (!blas.isILP64) && (!lapack.isILP64);
> +assert numpy.blas == blas.provider;
> +
> +buildPythonPackage {
> +  pname = "primme";
> +  version = "3.2.2";

Same
