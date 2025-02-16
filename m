From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unity-test:init at 2.61
Date: Sun, 16 Feb 2025 22:09:55 +0000
Message-ID: <381665.rc1957426051@nixpkgs.nixlore.dev>
In-Reply-To: <381665.patch.baccfe894040@nixpkgs.nixlore.dev>
References: <381665@nixpkgs.nixlore.dev> <381665.patch.baccfe894040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381665#discussion_r1957426051
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unity-test/package.nix b/pkgs/by-name/un/unity-test/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  cmakeFlags = [ ];
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Unity Unit Testing Framework";

all new packages must have a maintainer. Add yourself or find a willing adopter.
