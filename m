From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 13 May 2025 13:09:06 +0000
Message-ID: <401753.rc2086790365@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072049039@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072049039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2086790365
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gz-cmake
> +  ];
> +
> +  buildInputs = [

Just saw another comment with `python3.withPackages (p: [ p.pybind11 ])` : this would work too
