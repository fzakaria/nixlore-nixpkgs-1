From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgscv: init package + module
Date: Sat, 01 Mar 2025 20:23:43 +0000
Message-ID: <386064.rc1976485918@nixpkgs.nixlore.dev>
In-Reply-To: <386064.rc1976464848@nixpkgs.nixlore.dev>
References: <386064@nixpkgs.nixlore.dev> <386064.rc1976464848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386064#discussion_r1976485918
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgscv/package.nix b/pkgs/by-name/pg/pgscv/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule rec {
> +  pname = "pgscv";
> +  version = "0.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "CHERTS";
> +    repo = "pgscv";
> +    rev = "v${version}";

Done
