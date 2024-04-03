From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Wed, 03 Apr 2024 17:10:47 +0000
Message-ID: <296461.rc1550140063@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1549126877@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1549126877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1550140063
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rev = "${pname}-${version}";
> +    hash = "sha256-HfmvLi9IBWlaGAn2Ej4Bnm4b3l19jEXwNl5IUkdVxi0=";
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +  propagatedBuildInputs = [

I found myself repeating the same depencies that were needed for `libmambapy` and I understood `propagatedBuildInputs` to be the correct choice here.
