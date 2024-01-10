From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graplang: init at 1.46
Date: Wed, 10 Jan 2024 19:24:48 +0000
Message-ID: <272864.rc1447852909@nixpkgs.nixlore.dev>
In-Reply-To: <272864.rc1447783614@nixpkgs.nixlore.dev>
References: <272864@nixpkgs.nixlore.dev> <272864.rc1447783614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272864#discussion_r1447852909
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graplang/package.nix b/pkgs/by-name/gr/graplang/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchurl
> +, flex
> +, bison
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "graplang";
> +  version = "1.46";

Thanks for taking the time to review this PR and suggesting an improvement, @pbsds, much appreciated.
