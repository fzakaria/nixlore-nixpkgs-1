From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.kornia: 0.7.1 -> 0.7.2
Date: Thu, 21 Mar 2024 23:39:57 +0000
Message-ID: <297876.rc1534854162@nixpkgs.nixlore.dev>
In-Reply-To: <297876.rc1534853640@nixpkgs.nixlore.dev>
References: <297876@nixpkgs.nixlore.dev> <297876.rc1534853640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297876#discussion_r1534854162
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kornia-rs/default.nix b/pkgs/development/python-modules/kornia-rs/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  dontUseCmakeConfigure = true; # We only want to use CMake to build some Rust dependencies.
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kornia/kornia-rs/tree/main";
> +    description = "Python bindings to Low-level Computer Vision library in Rust";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bcdarwin ];

It's a helper package for `kornia` though, which he maintains. @bcdarwin is it OK if I put you here too?
