From: "MH0386" <MH0386@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fvm: init at 3.2.1
Date: Mon, 23 Dec 2024 22:34:41 +0000
Message-ID: <367700.rc1896171815@nixpkgs.nixlore.dev>
In-Reply-To: <367700.rc1896084509@nixpkgs.nixlore.dev>
References: <367700@nixpkgs.nixlore.dev> <367700.rc1896084509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367700#discussion_r1896171815
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "3.2.1";
> +  src = fetchFromGitHub {
> +    owner = "leoafarias";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-i7sJRBrS5qyW8uGlx+zg+wDxsxgmolTMcikHyOzv3Bs=";
> +  };
> +  autoPubspecLock = "${src}/pubspec.lock";

Why I cannot? I wanted to use the lock file from the repo to be up-to-date.
