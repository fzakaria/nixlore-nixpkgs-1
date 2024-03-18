From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 20:34:55 +0000
Message-ID: <291245.rc1529240928@nixpkgs.nixlore.dev>
In-Reply-To: <291245.patch.f6d41f4b2305@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.patch.f6d41f4b2305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529240928
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluthon/default.nix b/pkgs/development/python-modules/pluthon/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    uplc
> +    graphlib-backport

This could be optional, and deactivated for python >= 3.9
