From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Sun, 09 Jun 2024 14:20:03 +0000
Message-ID: <299093.rc1632311374@nixpkgs.nixlore.dev>
In-Reply-To: <299093.rc1632309632@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.rc1632309632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1632311374
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pkg-config,
> +  glib,
> +  tzdata,
> +  libical,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "vzic";
> +  version = "2024a";

I prefer to pin the rev to that commit. Putting the tzdata version in pname seems to be weird.
