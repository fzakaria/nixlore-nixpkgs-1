From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Thu, 16 Jan 2025 18:07:48 +0000
Message-ID: <373998.rc1918985321@nixpkgs.nixlore.dev>
In-Reply-To: <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev> <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#discussion_r1918985321
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +  python3,
> +  libffi,
> +  xorg,
> +  mesa, # Mesa for OpenGL support
> +  libGL, # Added explicit libGL dependency
> +}:
> +let
> +  llvm-patch = writeText "llvm-3.8.0-extempore.patch" ''

It would be better to add the patch as a separate file.
