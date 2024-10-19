From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Sat, 19 Oct 2024 06:58:49 +0000
Message-ID: <349547.rc1807209576@nixpkgs.nixlore.dev>
In-Reply-To: <349547.rc1806725948@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev> <349547.rc1806725948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#discussion_r1807209576
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-ocl/default.nix b/pkgs/development/python-modules/pytorch-ocl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  meta = with lib; {
> +    description = "DLPrimitives/OpenCL out of tree backend for pytorch";
> +    maintainers = with maintainers; [ gm6k ];
> +    license = licenses.mit;
> +    homepage = "https://github.com/artyom-beilis/pytorch_dlprim";
> +    changelog = "https://github.com/artyom-beilis/pytorch_dlprim/releases/tag/${src.rev}";
> +  };
> +}

See above.
