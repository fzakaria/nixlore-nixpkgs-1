From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wrapcco: init at 0.1.3
Date: Sun, 09 Mar 2025 07:39:27 +0000
Message-ID: <385673.rc1986241098@nixpkgs.nixlore.dev>
In-Reply-To: <385673.patch.d8320b4ace82@nixpkgs.nixlore.dev>
References: <385673@nixpkgs.nixlore.dev> <385673.patch.d8320b4ace82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385673#discussion_r1986241098
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wrapcco/default.nix b/pkgs/development/python-modules/wrapcco/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    numpy
> +    setuptools
> +  ];
> +
> +  doCheck = false;

Please add a comment why tests are disabled, this is a common practice we do.
