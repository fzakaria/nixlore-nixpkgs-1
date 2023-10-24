From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 24 Oct 2023 23:15:11 +0000
Message-ID: <263048.rc1370919603@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.b5dce72180fe@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.b5dce72180fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1370919603
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -14,10 +14,12 @@
> [...]
>  , libxml2
>  , lit
> +, llvm
>  , filelock
>  , torchWithRocm
>  , python
>  , cudaPackages
> +, cudaSupport ? false

`config.cudaSupport`?
