From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Sat, 19 Oct 2024 23:57:33 +0000
Message-ID: <349547.rc1807519798@nixpkgs.nixlore.dev>
In-Reply-To: <349547.rc1806723560@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev> <349547.rc1806723560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#discussion_r1807519798
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-ocl/default.nix b/pkgs/development/python-modules/pytorch-ocl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rmdir $out/python
> +  '';
> +
> +  pythonImportsCheck = [
> +    "pytorch_ocl"
> +  ];
> +
> +  meta = with lib; {

Given the large number of packages using `meta = with lib; {...` currently, I guess it's indeed fine, and will stick with it for now. Anyway thanks for the pointer.
