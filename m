From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: default enableEGL to true
Date: Sun, 21 Jul 2024 22:41:09 +0000
Message-ID: <328907.rc1685825323@nixpkgs.nixlore.dev>
In-Reply-To: <328907.rc1685739296@nixpkgs.nixlore.dev>
References: <328907@nixpkgs.nixlore.dev> <328907.rc1685739296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328907#discussion_r1685825323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, cmake
> +, libGLU
> +, libXmu
> +, libXi
> +, libXext
>  , OpenGL
> -, enableEGL ? false
> +, enableEGL ? (!stdenv.isDarwin)

I'll leave that up to the big reformatting :-)
