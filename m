From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ternimal: init at 0.1.0-unstable-2017-12-31
Date: Wed, 03 Apr 2024 09:49:30 +0000
Message-ID: <301145.rc1549378809@nixpkgs.nixlore.dev>
In-Reply-To: <301145.rc1549361201@nixpkgs.nixlore.dev>
References: <301145@nixpkgs.nixlore.dev> <301145.rc1549361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301145#discussion_r1549378809
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ternimal/package.nix b/pkgs/by-name/te/ternimal/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "ternimal";
> +  version = "unstable-2017-12-31";
> +
> +  src = fetchFromGitHub {
> +    owner = "p-e-w";
> +    repo = pname;

more info here https://github.com/NixOS/nixpkgs/issues/277994
