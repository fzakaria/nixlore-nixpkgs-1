From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Tue, 07 May 2024 09:12:00 +0000
Message-ID: <301260.rc1592091628@nixpkgs.nixlore.dev>
In-Reply-To: <301260.rc1591232706@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.rc1591232706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1592091628
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +, lzop
> +, xz
> +, zstd
> +}:
> +
> +let
> +  # Raw unwrapped scripts.
> +  scriptsRaw = stdenvNoCC.mkDerivation {

Okay, the latest version is indeed cleaner.
