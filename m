From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2pd-tools: init at 2.56.0
Date: Mon, 31 Mar 2025 07:51:22 +0000
Message-ID: <387286.rc2020556616@nixpkgs.nixlore.dev>
In-Reply-To: <387286.rc1986153136@nixpkgs.nixlore.dev>
References: <387286@nixpkgs.nixlore.dev> <387286.rc1986153136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387286#discussion_r2020556616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd-tools/package.nix b/pkgs/by-name/i2/i2pd-tools/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  boost,
> +  zlib,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "i2pd-tools";
> +  version = "unstable";

Although 2.56.0 could just be the version for the used library. In which we set `0-unstable-YYYY-MM-DD` with the date of commit as version
