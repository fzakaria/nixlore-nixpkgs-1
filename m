From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 14 May 2025 22:48:35 +0000
Message-ID: <401753.rc2089871161@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072459474@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072459474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2089871161
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "gz-math";
> +    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-E7u3EtpqNLvcqI5ycezwwAlbVHM3JdqeyLFWYlEaOYo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gz-cmake

If you don't want to, then don't add the module, and only include modules required for building just the library. Up to you.
