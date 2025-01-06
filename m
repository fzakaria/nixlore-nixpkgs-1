From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Mon, 06 Jan 2025 02:18:24 +0000
Message-ID: <370942.rc1903481464@nixpkgs.nixlore.dev>
In-Reply-To: <370942.rc1903157293@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.rc1903157293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1903481464
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "unlimitedbacon";
> +    repo = pname;
> +    rev = "6bc90573b2cddda3f8916b2716898298475406c0";
> +    sha256 = "sha256-G5zk1FR18rhWdC1S1cGOcsAHRpq03A7+ivNs4sUpl54=";
> +  };
> +
> +  doCheck = false;

If they only need a dir create a dir with `mktemp -d` then and pass it to a environment variable in preCheck
