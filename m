From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boosteroid: init at 1.8.4
Date: Mon, 13 May 2024 18:46:45 +0000
Message-ID: <300361.rc1598899165@nixpkgs.nixlore.dev>
In-Reply-To: <300361.rc1597583546@nixpkgs.nixlore.dev>
References: <300361@nixpkgs.nixlore.dev> <300361.rc1597583546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300361#discussion_r1598899165
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boosteroid/package.nix b/pkgs/by-name/bo/boosteroid/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  name = "boosteroid";
> +  version = "1.8.4";
> +
> +  # They don't provide a way to download a specific version, and I didn't find developer contacts yet.
> +  src = fetchurl {
> +    url = "https://boosteroid.com/linux/installer/boosteroid-install-x64.deb";

Using an unstable source is not going to pass for nixpkgs. You need a stable mirror.
