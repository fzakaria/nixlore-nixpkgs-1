From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 22:37:34 +0000
Message-ID: <288644.rc1490150500@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1489978970@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1489978970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1490150500
X-GitHub-Login: SomeoneSerge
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

👍🏻 it's ok to start out with the submodules, maybe someone refactors this in the future
