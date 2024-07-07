From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: init
Date: Sun, 07 Jul 2024 14:06:07 +0000
Message-ID: <324905.rc1667701652@nixpkgs.nixlore.dev>
In-Reply-To: <324905.rc1667701354@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev> <324905.rc1667701354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905#discussion_r1667701652
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "hello-cpp";
> +  src = ./src;
> +  nativeBuildInputs = [ cmake ninja ];

Any suggestions for who I can put down as a maintainer? My sense is that it should belong to whoever maintains the stdenv in a sense, since if it's broken it would fall to the stdenv/compilers to figure out why. I can't realistically volunteer myself unfortunately.
