From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Sat, 10 Feb 2024 12:58:05 +0000
Message-ID: <287629.rc1485100219@nixpkgs.nixlore.dev>
In-Reply-To: <287629.rc1485094426@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev> <287629.rc1485094426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#discussion_r1485100219
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unix-privesc-check/package.nix b/pkgs/by-name/un/unix-privesc-check/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://pentestmonkey.net/tools/unix-privesc-check/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-4fhef2n6ut0jdWo9dqDj2GSyHih2O2DOLmGBKQ0cGWk=";
> +  };
> +
> +  installPhase = ''
> +    install -Dm 755 unix-privesc-check $out/bin/unix-privesc-check

Fixed
