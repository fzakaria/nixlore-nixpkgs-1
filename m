From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 01:34:33 +0000
Message-ID: <415100.rc2134904030@nixpkgs.nixlore.dev>
In-Reply-To: <415100.patch.bd0770a8ede4@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev> <415100.patch.bd0770a8ede4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2134904030
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "sideswap";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sideswap-io";
> +    repo = "sideswapclient";
> +    rev = "v${version}";
> +    sha256 = "sha256-IUUMlaEIUil07nhjep1I+F1WEWakQZfhy42ZlnyRLcQ=";

Fixed
