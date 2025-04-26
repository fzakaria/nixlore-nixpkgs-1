From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 26 Apr 2025 22:12:46 +0000
Message-ID: <401753.rc2061638547@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2061638547
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    eigen
> +    gz-cmake
> +    gz-utils
> +    python3
> +    ruby
> +    swig
> +  ];
> +

The program has tests, so please try `doCheck = true`;
Take a look at https://github.com/NixOS/nixpkgs/pull/401787 to see how this could be done; I see both packages have a similar folder structure.
