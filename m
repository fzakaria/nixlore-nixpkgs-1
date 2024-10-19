From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Sat, 19 Oct 2024 07:02:41 +0000
Message-ID: <349547.rc1807210034@nixpkgs.nixlore.dev>
In-Reply-To: <349547.rc1806723560@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev> <349547.rc1806723560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#discussion_r1807210034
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

Considering that, but could you give me more information about why going without the `with` statement is better? I'm asking because I had PRs where the exact opposite (moving `lib` outside into a `with` statement) was requested in reviews.
