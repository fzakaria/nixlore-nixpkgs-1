From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings-daemon: init at unstable-2023-12-29
Date: Tue, 26 Dec 2023 23:23:03 +0000
Message-ID: <266360.rc1436642495@nixpkgs.nixlore.dev>
In-Reply-To: <266360.rc1436632543@nixpkgs.nixlore.dev>
References: <266360@nixpkgs.nixlore.dev> <266360.rc1436632543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266360#discussion_r1436642495
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = "29b47fed5f64e1f2ee3494d9230256c9fb1873aa";
> +    hash = "sha256-+AAy8iVYCCJUVsA5oDRsWu9tYF6x1m4yiebw5CTz4i0=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

Same reasoning as the other review comment I left (git dependencies are not supported by rustPlatform at this time)
