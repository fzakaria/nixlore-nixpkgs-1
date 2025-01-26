From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Sun, 26 Jan 2025 21:55:23 +0000
Message-ID: <373998.rc1929880212@nixpkgs.nixlore.dev>
In-Reply-To: <373998.rc1929879320@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev> <373998.rc1929879320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#discussion_r1929880212
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  libffi,
> +  xorg,
> +  mesa,
> +  libGL,
> +}:
> +
> +let
> +  llvm-patched = stdenv.mkDerivation {

No, anything under LLVM 12 isn't supported at all. v3.8.0 hasn't even been supported by upstream in many years.
