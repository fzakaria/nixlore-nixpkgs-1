From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] degit-rs: init at 0.1.3-unstable
Date: Wed, 14 May 2025 13:21:39 +0000
Message-ID: <406990.rc2088931132@nixpkgs.nixlore.dev>
In-Reply-To: <406990.r2840170089@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev> <406990.r2840170089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990#discussion_r2088931132
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/degit-rs/package.nix b/pkgs/by-name/de/degit-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = pname;
> +    rev = "c7dbeb75131510a79400838e081b90665c654c80";
> +    hash = "sha256-swyfKnYQ+I4elnDnJ0yPDUryiFXEVnrGt9xHWiEe6wo=";
> +  };
> +
> +  cargoPatches = [ ./add-Cargo.lock.patch ];
> +
> +  sourceRoot = src.name;

`sourceRoot` is usually added just after `src`.
