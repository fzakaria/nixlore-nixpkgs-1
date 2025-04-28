From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Mon, 28 Apr 2025 17:25:59 +0000
Message-ID: <401730.rc2064148387@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2063961075@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2063961075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2064148387
X-GitHub-Login: Guelakais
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

done
