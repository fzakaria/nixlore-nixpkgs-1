From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Wed, 06 Mar 2024 02:47:23 +0000
Message-ID: <293107.rc1513745296@nixpkgs.nixlore.dev>
In-Reply-To: <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1513745296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pynvml
> +    rich
> +  ];
> +
> +  pythonImportsCheck = [ "scalene" ];
> +
> +  meta = with lib; {
> +    description = "Scalene: A high-resolution, low-overhead CPU, GPU, and memory profiler for Python with AI-powered optimization suggestions";

```suggestion
    description = "High-resolution, low-overhead CPU, GPU, and memory profiler for Python with AI-powered optimization suggestions";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
