From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpfilter: init at 0.2.1
Date: Sun, 09 Mar 2025 07:23:23 +0000
Message-ID: <388342.rc1986238452@nixpkgs.nixlore.dev>
In-Reply-To: <388342.rc1986211436@nixpkgs.nixlore.dev>
References: <388342@nixpkgs.nixlore.dev> <388342.rc1986211436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388342#discussion_r1986238452
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpfilter/package.nix b/pkgs/by-name/bp/bpfilter/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    bison
> +    cmake
> +    cmocka
> +    doxygen
> +    flex
> +    lcov
> +    pkg-config
> +    python3.pkgs.sphinx

awesome, switched to use that instead
