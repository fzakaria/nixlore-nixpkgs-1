From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 30 Mar 2025 15:36:40 +0000
Message-ID: <394621.rc2020185949@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2020182675@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2020182675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2020185949
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = pname;
> +    rev = toString version;
> +    hash = "sha256-rFnaYmS0IA2Bh6+aOUVsJRYlBHzMPDTJzdCyPhBD8LA=";
> +  };
> +
> +  preBuild = ''
> +    prisma generate
> +    cp ./scripts/build.env .env

Correct, I will add a comment about it.
