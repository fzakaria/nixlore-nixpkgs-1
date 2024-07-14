From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 18:08:48 +0000
Message-ID: <326745.rc1677180438@nixpkgs.nixlore.dev>
In-Reply-To: <326745.rc1677166972@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.rc1677166972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677180438
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +    make docs
> +  '';
> +
> +  installPhase = ''
> +    make install PREFIX=$out

it is working. also consider this dependency for merge #327164 @SuperSandro2000
