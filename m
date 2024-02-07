From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding HTcondor 23.3.0 and scitoken-cpp 1.1.0
Date: Wed, 07 Feb 2024 20:06:55 +0000
Message-ID: <287034.rc1482021092@nixpkgs.nixlore.dev>
In-Reply-To: <287034.patch.444c471d79ae@nixpkgs.nixlore.dev>
References: <287034@nixpkgs.nixlore.dev> <287034.patch.444c471d79ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287034#discussion_r1482021092
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htcondor/package.nix b/pkgs/by-name/ht/htcondor/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  cmakeFlags = [ "-DSYSTEM_NAME=NixOS" "-DWITH_PYTHON_BINDINGS=false" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://htcondor.org/";
> +    description =
> +      "HTCondor is a software system that creates a High-Throughput Computing (HTC) environment.";

```suggestion
      "HTCondor is a software system that creates a High-Throughput Computing (HTC) environment";
```
