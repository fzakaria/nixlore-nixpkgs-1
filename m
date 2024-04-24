From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Wed, 24 Apr 2024 02:48:37 +0000
Message-ID: <301730.rc1577166278@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1555876755@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1555876755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1577166278
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "spectral-language-server";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "luizcorreia";
> +    repo = pname;
> +    rev = "c9a7752b08e6bba937ef4f5435902afd41b6957f";

I fixed this point out in https://github.com/NixOS/nixpkgs/pull/301730/commits/dea763e84ec915103181faed5b12d8058dff342b.
