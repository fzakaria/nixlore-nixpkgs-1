From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Mon, 17 Feb 2025 04:22:05 +0000
Message-ID: <372403.rc1957573146@nixpkgs.nixlore.dev>
In-Reply-To: <372403.rc1957393604@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.rc1957393604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1957573146
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    xorg.libxkbfile
> +  ];
> +in
> +stdenv.mkDerivation {
> +  pname = "bs-manager";
> +  inherit version;
> +
> +  system = "x86_64-linux";

I don't quite remember, I think when I was initially doing this package I used the version in two places so I wanted it declared somewhere else in order to update both spots, but I ended up removing that and just left the inherit version there
