From: "da-luce" <da-luce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 02:08:41 +0000
Message-ID: <373316.rc1912600687@nixpkgs.nixlore.dev>
In-Reply-To: <373316.rc1912589797@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.rc1912589797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1912600687
X-GitHub-Login: da-luce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    owner = "da-luce";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1zgsyh0igw351zv1bd80i8bx93k4lbhvfb26rs8pzjkbpj8b89rm";
> +  };
> +
> +  bsc5File = fetchurl {
> +    url = "http://tdc-www.harvard.edu/catalogs/BSC5";

Good idea. Interestingly enough, tests fail on all of the snapshots I tried. I attempted making a new one but that hasn't appeared yet. Will investigate some more.

Edit: found a snapshot with the correct hash. Not sure what was going wrong.
