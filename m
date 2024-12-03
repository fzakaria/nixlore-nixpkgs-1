From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Tue, 03 Dec 2024 05:48:06 +0000
Message-ID: <331478.rc1867090040@nixpkgs.nixlore.dev>
In-Reply-To: <331478.rc1865636682@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.rc1865636682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r1867090040
X-GitHub-Login: FliegendeWurst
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

> This is another Tauri app in nixpkgs that does the same thing regarding importing Cargo.lock:

That is because it hasn't been updated to the new fetcher, I believe.
