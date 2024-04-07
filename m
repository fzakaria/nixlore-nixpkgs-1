From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxlsxwriter: 1.1.5 -> 1.1.7
Date: Sun, 07 Apr 2024 02:07:58 +0000
Message-ID: <301969.rc1554796775@nixpkgs.nixlore.dev>
In-Reply-To: <301969.patch.89f87a7a8b70@nixpkgs.nixlore.dev>
References: <301969@nixpkgs.nixlore.dev> <301969.patch.89f87a7a8b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301969#discussion_r1554796775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxlsxwriter/default.nix b/pkgs/development/libraries/libxlsxwriter/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "jmcnamara";
>      repo = "libxlsxwriter";
>      rev = "RELEASE_${version}";
> -    hash = "sha256-fC03LwZIUkEsAs9TN0n2z0iSOGPAtVCeuW5rxC7Ek7Q=";
> +    hash = "sha256-bJ0NMbK9c21YYdcg/TW3ePSDVi5hly6lSW7wXFskI8M=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  nativeCheckInputs = [
```
