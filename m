From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Mon, 28 Apr 2025 15:42:31 +0000
Message-ID: <401730.rc2063961075@nixpkgs.nixlore.dev>
In-Reply-To: <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2063961075
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    catkin-pkg
> +    pyyaml
> +    distro
> +    distutils

Non-blocking nit for me, but I imagine other reviewers will want you to sort these alphabetically
