From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 14 May 2025 22:50:15 +0000
Message-ID: <401753.rc2089872505@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072460143@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072460143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2089872505
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-math";
> +    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-E7u3EtpqNLvcqI5ycezwwAlbVHM3JdqeyLFWYlEaOYo=";
> +  };
> +

Well, yes :) you now no longer have a gtest. nixpkgs allows you to add one in `checkInputs`.
