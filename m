From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sun, 01 Jun 2025 21:27:57 +0000
Message-ID: <413001.rc2119600934@nixpkgs.nixlore.dev>
In-Reply-To: <413001.rc2119579101@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.rc2119579101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2119600934
X-GitHub-Login: weirdrock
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

Didn't know, I'm used to using `rec`. Done.

> :D I should have taken the time to do it as pretty as you did

There's a diff symbol button in the top bar that helps create it.
