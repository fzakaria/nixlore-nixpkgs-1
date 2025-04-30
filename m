From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 30 Apr 2025 14:45:09 +0000
Message-ID: <401753.rc2068823684@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2068468631@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2068468631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2068823684
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-E7u3EtpqNLvcqI5ycezwwAlbVHM3JdqeyLFWYlEaOYo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gz-cmake
> +    gz-utils

done
