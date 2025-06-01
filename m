From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sun, 01 Jun 2025 22:12:54 +0000
Message-ID: <413001.rc2119653416@nixpkgs.nixlore.dev>
In-Reply-To: <413001.rc2119579101@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.rc2119579101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2119653416
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  boost,
> +  fmt,
> +  hyperscan,
> +  opencv,
> +  tbb_2021_11,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

Also last time I checked it doesnt work for all types of mkDerivation, for python e.g it didn't work when i tried it last time. But i think it is the better system, also helps you avoid infinite recursions
