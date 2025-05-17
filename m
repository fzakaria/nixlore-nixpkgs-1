From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 17 May 2025 06:35:58 +0000
Message-ID: <406725.rc2093982197@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2093982197
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    "cmd/daemon"
> +    "cmd/norduser"
> +  ];
> +
> +  postInstall = ''
> +    # rename to standard names
> +    BIN_DIR=$out/bin
> +    mv $BIN_DIR/daemon $BIN_DIR/nordvpnd

Can you use `install` with correct flags instead ?
