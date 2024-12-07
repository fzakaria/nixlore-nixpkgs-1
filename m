From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mplcursors: init at 0.6
Date: Sat, 07 Dec 2024 21:23:42 +0000
Message-ID: <361795.rc1874565999@nixpkgs.nixlore.dev>
In-Reply-To: <361795.rc1873421581@nixpkgs.nixlore.dev>
References: <361795@nixpkgs.nixlore.dev> <361795.rc1873421581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361795#discussion_r1874565999
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplcursors/default.nix b/pkgs/development/python-modules/mplcursors/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anntzer";
> +    repo = "mplcursors";
> +    rev = "v${version}";
> +    hash = "sha256-L5pJqRpgPRQEsRDoP10+Pi8uzH5TQNBuGRx7hIL1x7s=";
> +  };
> +
> +  nativeBuildInputs = [

Thanks. Changed accordingly.
