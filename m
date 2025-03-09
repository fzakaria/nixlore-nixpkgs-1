From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpfilter: init at 0.2.1
Date: Sun, 09 Mar 2025 07:22:45 +0000
Message-ID: <388342.rc1986238287@nixpkgs.nixlore.dev>
In-Reply-To: <388342.rc1986210728@nixpkgs.nixlore.dev>
References: <388342@nixpkgs.nixlore.dev> <388342.rc1986210728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388342#discussion_r1986238287
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpfilter/package.nix b/pkgs/by-name/bp/bpfilter/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cmakeFlags = [
> +    "-DNO_TESTS=1" # tries to clone nftables
> +    "-DNO_CHECKS=1"
> +    "-DNO_BENCHMARKS=1"
> +  ];
> +
> +  # required to use interface name as format string
> +  env.NIX_CFLAGS_COMPILE = "-Wno-format-security";

no longer needed with 0.2.1!
