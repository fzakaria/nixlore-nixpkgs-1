From: "tfkhdyt" <tfkhdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Mon, 02 Dec 2024 12:03:19 +0000
Message-ID: <331478.rc1865731526@nixpkgs.nixlore.dev>
In-Reply-To: <331478.rc1865636682@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.rc1865636682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r1865731526
X-GitHub-Login: tfkhdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minipom/package.nix b/pkgs/by-name/mi/minipom/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-hUhGU2w4ndmU7KpFr+E4tTWkvpI8PuglPXRkyf1Q2Ys=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

How can i do that? It's my first time publishing Rust Tauri app
