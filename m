From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sun, 31 Mar 2024 20:22:57 +0000
Message-ID: <291129.rc1545796809@nixpkgs.nixlore.dev>
In-Reply-To: <291129.patch.e6841d032ed6@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.patch.e6841d032ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1545796809
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tic-80";
> +  version = "${major}.${minor}.${revision}";
> +
> +  src = fetchFromGitHub {
> +    owner = "nesbox";
> +    repo = "TIC-80";
> +    rev = "v" + version;

Nit: String interpolation is usually preferred to concatenation.
