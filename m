From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Sat, 19 Oct 2024 07:00:18 +0000
Message-ID: <349547.rc1807209752@nixpkgs.nixlore.dev>
In-Reply-To: <349547.rc1806722689@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev> <349547.rc1806722689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#discussion_r1807209752
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12987,6 +12987,8 @@ self: super: with self; {
>  
>    pytools = callPackage ../development/python-modules/pytools { };
>  
> +  pytorch-ocl = callPackage ../development/python-modules/pytorch-ocl { };

Thanks, fixed.
