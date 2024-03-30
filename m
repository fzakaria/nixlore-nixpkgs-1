From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saunafs: init at 4.0.1
Date: Sat, 30 Mar 2024 17:02:57 +0000
Message-ID: <297811.rc1545462114@nixpkgs.nixlore.dev>
In-Reply-To: <297811.patch.3d9749f88bcc@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev> <297811.patch.3d9749f88bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811#discussion_r1545462114
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    (boost175.override { stdenv = gcc11Stdenv; })
> +    (yaml-cpp.override { stdenv = gcc11Stdenv; })

Can you provide a comment why this override is needed?
