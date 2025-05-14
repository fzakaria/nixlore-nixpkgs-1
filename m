From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] degit-rs: init at 0.1.3-unstable
Date: Wed, 14 May 2025 13:23:46 +0000
Message-ID: <406990.rc2088935810@nixpkgs.nixlore.dev>
In-Reply-To: <406990.r2840170089@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev> <406990.r2840170089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990#discussion_r2088935810
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/degit-rs/package.nix b/pkgs/by-name/de/degit-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "psnszsn";
> +    repo = pname;
> +    rev = "c7dbeb75131510a79400838e081b90665c654c80";
> +    hash = "sha256-swyfKnYQ+I4elnDnJ0yPDUryiFXEVnrGt9xHWiEe6wo=";
> +  };
> +
> +  cargoPatches = [ ./add-Cargo.lock.patch ];

I think there's no need to create a patch, the `cargo.lock` file can be linked in this derivation (if I am not mistaken).
