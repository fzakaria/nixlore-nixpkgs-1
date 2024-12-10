From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: init at 0-unstable-2024-12-10
Date: Tue, 10 Dec 2024 05:33:24 +0000
Message-ID: <363738.rc1877346953@nixpkgs.nixlore.dev>
In-Reply-To: <363738.rc1876906713@nixpkgs.nixlore.dev>
References: <363738@nixpkgs.nixlore.dev> <363738.rc1876906713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363738#discussion_r1877346953
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-Ig4Amc9zc6rfwh4CyBhhk05/5Y8JpBT8OflxHXtTuOs=";
> +  };
> +
> +  vendorHash = "sha256-kg5b3tzwyAhn00GwdUDf4OdYZvCJZHgkgpzHFWy5SxI=";
> +
> +  doCheck = false; # NOTE: Tests are disabled due to a bug in the tests upstream. Uncomment when the bug is fixed.
> +
> +  fixupPhase = ''

This seems to work well and should be indeed a better place to rename the binary. Modified.
