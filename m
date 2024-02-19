From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: init at 2023.12.16
Date: Mon, 19 Feb 2024 15:00:02 +0000
Message-ID: <289715.rc1494677252@nixpkgs.nixlore.dev>
In-Reply-To: <289715.rc1493913670@nixpkgs.nixlore.dev>
References: <289715@nixpkgs.nixlore.dev> <289715.rc1493913670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289715#discussion_r1494677252
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "shh";
> +  version = "2023.12.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "desbma";

Oops, I used the wrong URL for meta.homepage. I believe desbma is the original author (as stated in project README) and synactiv forked it (Synactiv is a French IT company, maybe desbma is working there?).
