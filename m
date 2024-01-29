From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Mon, 29 Jan 2024 16:55:15 +0000
Message-ID: <268559.rc1469906909@nixpkgs.nixlore.dev>
In-Reply-To: <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1469906909
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -38,10 +52,11 @@ rustPlatform.buildRustPackage {
>        - tailord: Daemon handling fan, keyboard and general HW support for Tuxedo laptops
>        - tailor: CLI
>      '';
> -    homepage = "https://github.com/AaronErhardt/tuxedo-rs";
> +    homepage = "https://github.com/${owner}/${name}";

The way this was done previously is better, also because this doesn't typically change much.
