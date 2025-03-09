From: "MulliganSecurity" <MulliganSecurity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2pd-tools: init at 2.56.0
Date: Sun, 09 Mar 2025 09:08:37 +0000
Message-ID: <387286.rc1986259433@nixpkgs.nixlore.dev>
In-Reply-To: <387286.rc1986153136@nixpkgs.nixlore.dev>
References: <387286@nixpkgs.nixlore.dev> <387286.rc1986153136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387286#discussion_r1986259433
X-GitHub-Login: MulliganSecurity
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

I understood that as "update for i2pd 2.56.0", should I use the i2pd version number?
