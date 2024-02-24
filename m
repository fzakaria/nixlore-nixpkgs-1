From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 14:22:40 +0000
Message-ID: <291129.rc1501559887@nixpkgs.nixlore.dev>
In-Reply-To: <291129.patch.e6841d032ed6@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.patch.e6841d032ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1501559887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  buildInputs = [
> +    cmake
> +    pkg-config
> +    wayland-protocols
> +    python3
> +    ruby
> +    rake
> +    git

I suspect that most of those go to nativeBuildInputs because they are run on the system that builds the package
