From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyemvue: init at 0.18.0
Date: Fri, 02 Feb 2024 01:12:14 +0000
Message-ID: <278804.rc1475396556@nixpkgs.nixlore.dev>
In-Reply-To: <278804.patch.0740d47320a7@nixpkgs.nixlore.dev>
References: <278804@nixpkgs.nixlore.dev> <278804.patch.0740d47320a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278804#discussion_r1475396556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemvue/default.nix b/pkgs/development/python-modules/pyemvue/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/magico13/PyEmVue/releases/tag/v${version}";
> +    description = "A Python Library for reading data from the Emporia Vue energy monitoring system.";
> +    homepage = "https://github.com/magico13/PyEmVue";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ presto8 ];

You need to add yourself to `maintainers/maintainer-list.nix` in a separate commit.
