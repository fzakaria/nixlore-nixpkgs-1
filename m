From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymilvus: 2.5.3 -> 2.5.4
Date: Sun, 09 Feb 2025 20:11:32 +0000
Message-ID: <380690.rc1948229928@nixpkgs.nixlore.dev>
In-Reply-To: <380690.rc1948224686@nixpkgs.nixlore.dev>
References: <380690@nixpkgs.nixlore.dev> <380690.rc1948224686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380690#discussion_r1948229928
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
> @@ -1,75 +1,88 @@
> [...]
>    ];
>  
> -  nativeBuildInputs = [
> -    gitpython
> -    setuptools-scm
> -    wheel
> +  pythonRemoveDeps = [
> +    "milvus-lite"

Sorry I just saw your comment up there.
