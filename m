From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] smap: init at 0.1.12
Date: Sun, 05 Jan 2025 17:58:34 +0000
Message-ID: <371146.rc1903315171@nixpkgs.nixlore.dev>
In-Reply-To: <371146.rc1903294442@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev> <371146.rc1903294442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146#discussion_r1903315171
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smap/package.nix b/pkgs/by-name/sm/smap/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A drop-in replacement for Nmap powered by shodan.io";
> +    homepage = "https://github.com/s0md3v/Smap";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ ];

Yes, see [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details. Basically you add yourself to [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and your name into this `meta.maintainers` list.
