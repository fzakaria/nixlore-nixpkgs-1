From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delfin: init at 0.3.0
Date: Sat, 20 Jan 2024 21:38:16 +0000
Message-ID: <275607.rc1460672198@nixpkgs.nixlore.dev>
In-Reply-To: <275607.rc1452839025@nixpkgs.nixlore.dev>
References: <275607@nixpkgs.nixlore.dev> <275607.rc1452839025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275607#discussion_r1460672198
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delfin/package.nix b/pkgs/by-name/de/delfin/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    libglvnd
> +    libepoxy
> +    mpv
> +    openssl
> +  ];
> +
> +  mesonFlags = [
> +    "-Dprofile=release"

applied
