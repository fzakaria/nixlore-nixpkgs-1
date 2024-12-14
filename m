From: "unrooted" <unrooted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycdc: init at 0-unstable-2024-10-13
Date: Sat, 14 Dec 2024 20:43:01 +0000
Message-ID: <364760.rc1885383580@nixpkgs.nixlore.dev>
In-Reply-To: <364760.rc1883350781@nixpkgs.nixlore.dev>
References: <364760@nixpkgs.nixlore.dev> <364760.rc1883350781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364760#discussion_r1885383580
X-GitHub-Login: unrooted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pycdc/package.nix b/pkgs/by-name/py/pycdc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "pycdc";
> +    rev = "5e1c4037a96b966e4e6728c55b2d7ee8076a13c3";
> +    hash = "sha256-c/mfM2I8Rw136aQ3IAQOkkrOEtZ5LC/xKuWXzCItW2w=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {

never heard about this one neither, thanks for the info!
