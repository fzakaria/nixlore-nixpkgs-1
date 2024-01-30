From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 16:52:57 +0000
Message-ID: <268559.rc1471605751@nixpkgs.nixlore.dev>
In-Reply-To: <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1471605751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -37,24 +23,18 @@ stdenv.mkDerivation {
> [...]
> -    libadwaita
> -    gtk4
> -  ];
> +  buildInputs = [ cargo rustc meson ninja libadwaita gtk4 ];
>  
>    meta = with lib; {
> -    description = "Rust GUI for interacting with hardware from TUXEDO Computers";
> +    description =

same here
