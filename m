From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 21:31:47 +0000
Message-ID: <288644.rc1490091977@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1489978970@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1489978970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1490091977
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluta/package.nix b/pkgs/by-name/zl/zluta/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "3";
> +
> +  src = fetchFromGitHub {
> +    owner = "vosen";
> +    repo = "ZLUDA";
> +    rev = "v${version}";
> +    hash = "sha256-lykM18Ml1eeLMj/y6uPk34QOeh7Y59i1Y0Nr118Manw=";
> +    fetchSubmodules = true;

Not many, but it seemed to compile specific version of LLVM or something. Did couple takes on trying to get past the error I had by including similar version as a build input, but wasn't able to get that approach working. As I was able to compile this manually I ended up with just accepting the submodule and continuing with the approach that builds that as well.
