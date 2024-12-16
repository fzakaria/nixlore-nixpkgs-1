From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashrun2: init at 0.2.6
Date: Mon, 16 Dec 2024 13:45:30 +0000
Message-ID: <364952.rc1886842348@nixpkgs.nixlore.dev>
In-Reply-To: <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
References: <364952@nixpkgs.nixlore.dev> <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364952#discussion_r1886842348
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashrun2/package.nix b/pkgs/by-name/ba/bashrun2/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "bashrun2";
> +  version = "0.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "hbekel";
> +    repo = "bashrun2";
> +    rev = "v${version}";

`tag = "v${version}"` is a (slightly) safer option in case there is ever a branch with name matching the tag
