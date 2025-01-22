From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.whey, pythonPackages.whey-pth: init at 0.1.1
Date: Wed, 22 Jan 2025 23:42:51 +0000
Message-ID: <328025.rc1926124084@nixpkgs.nixlore.dev>
In-Reply-To: <328025.patch.d98f6da9f8db@nixpkgs.nixlore.dev>
References: <328025@nixpkgs.nixlore.dev> <328025.patch.d98f6da9f8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328025#discussion_r1926124084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apeye-core/default.nix b/pkgs/development/python-modules/apeye-core/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    domdf-python-tools
> +    idna
> +  ];
> +
> +  nativeCheckInputs = [ ];

Please fix.
