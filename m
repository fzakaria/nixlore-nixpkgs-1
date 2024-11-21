From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enzyme: init at 0.0.165
Date: Thu, 21 Nov 2024 08:28:30 +0000
Message-ID: <319163.rc1851572568@nixpkgs.nixlore.dev>
In-Reply-To: <319163.patch.ab96d4520cc7@nixpkgs.nixlore.dev>
References: <319163@nixpkgs.nixlore.dev> <319163.patch.ab96d4520cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319163#discussion_r1851572568
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://enzyme.mit.edu/";
> +    description = "High-performance automatic differentiation of LLVM and MLIR.";
> +    maintainers = with maintainers; [ kiranshila ];
> +    platforms = platforms.all;
> +    license = licenses.asl20-llvm;

```suggestion
  meta = {
    homepage = "https://enzyme.mit.edu/";
    description = "High-performance automatic differentiation of LLVM and MLIR.";
    maintainers = with lib.maintainers; [ kiranshila ];
    platforms = lib.platforms.all;
    license = lib.licenses.asl20-llvm;
```
