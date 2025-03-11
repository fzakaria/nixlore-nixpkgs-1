From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-streamdeck: init at 0.9.0
Date: Tue, 11 Mar 2025 18:56:06 +0000
Message-ID: <371284.rc1989951488@nixpkgs.nixlore.dev>
In-Reply-To: <371284.rc1987192456@nixpkgs.nixlore.dev>
References: <371284@nixpkgs.nixlore.dev> <371284.rc1987192456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371284#discussion_r1989951488
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-streamdeck/package.nix b/pkgs/by-name/ru/rust-streamdeck/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Done here: https://github.com/ryankurte/rust-streamdeck/pull/38
