From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undbx: init at 0.22-unstable-2019-02-11
Date: Thu, 29 Feb 2024 17:27:25 +0000
Message-ID: <291663.rc1507939038@nixpkgs.nixlore.dev>
In-Reply-To: <291663.rc1507518730@nixpkgs.nixlore.dev>
References: <291663@nixpkgs.nixlore.dev> <291663.rc1507518730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291663#discussion_r1507939038
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-leregcv3dv/D3WvFkYyjQePdKi4BgE0aj5PY6JiSKl8=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  makeFlags = [
> +    "CC=cc"
> +  ];

> Some builds hardcode gcc/g++ in their build scripts, that can usually be fixed with using something like makeFlags = [ "CC=cc" ]; or by patching the build scripts.

Looking at the build files, I don't see hardcoded gcc
