From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcov: init at 1.16
Date: Sat, 29 Mar 2025 19:20:06 +0000
Message-ID: <393729.rc2019955708@nixpkgs.nixlore.dev>
In-Reply-To: <393729.patch.067205043b07@nixpkgs.nixlore.dev>
References: <393729@nixpkgs.nixlore.dev> <393729.patch.067205043b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393729#discussion_r2019955708
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcov/package.nix b/pkgs/by-name/fa/fastcov/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  postFixup = ''
> +    substituteInPlace $out/bin/.fastcov-wrapped \
> +      --replace-fail "default='gcov'" "default='${libgcc.out}/bin/gcov'"
> +  '';
> +
> +  meta = {
> +    description = "Massively parallelized gcov wrapper";
> +    homepage = "https://github.com/RPGillespie6/fastcov";

```suggestion
    homepage = "https://github.com/RPGillespie6/fastcov";
    changelog = "https://github.com/RPGillespie6/fastcov/releases/tag/v${version}";
```
