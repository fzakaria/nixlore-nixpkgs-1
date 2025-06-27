From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minhtml: init 0.16.4
Date: Fri, 27 Jun 2025 11:46:13 +0000
Message-ID: <419273.rc2171752247@nixpkgs.nixlore.dev>
In-Reply-To: <419273.patch.987d1657a834@nixpkgs.nixlore.dev>
References: <419273@nixpkgs.nixlore.dev> <419273.patch.987d1657a834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419273#discussion_r2171752247
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minhtml/package.nix b/pkgs/by-name/mi/minhtml/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  # Upstream does not include a lock file so one has to be patched in.
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock

Ask upstream to provide one
