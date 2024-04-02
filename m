From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Tue, 02 Apr 2024 15:30:44 +0000
Message-ID: <299579.rc1548116255@nixpkgs.nixlore.dev>
In-Reply-To: <299579.rc1545473068@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.rc1545473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1548116255
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    owner = "GNOME/Incubator";
> +    repo = "papers";
> +    rev = "4374535f4f5e5cea613b2df7b3dc99e97da27d99";
> +    hash = "sha256-wjLRGENJ+TjXV3JPn/lcqv3DonAsJrC0OiLs1DoNHkc=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/shell-rs/Cargo.lock";

You will need to use `importCargoLock` with the lockfile copied to the repo, see other uses of the function in Nixpkgs.
