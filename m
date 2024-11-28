From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilp: init at 1.18
Date: Thu, 28 Nov 2024 23:06:18 +0000
Message-ID: <359950.rc1862746742@nixpkgs.nixlore.dev>
In-Reply-To: <359950.patch.1508c6ea4555@nixpkgs.nixlore.dev>
References: <359950@nixpkgs.nixlore.dev> <359950.patch.1508c6ea4555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359950#discussion_r1862746742
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilp/package.nix b/pkgs/by-name/ti/tilp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tilp";
> +  version = "1.18";
> +  src = fetchFromGitHub {
> +    owner = "debrouxl";
> +    repo = "tilp_and_gfm";
> +    rev = "9fb0fab9e91b5d5a43a1d907197734264b68fc6d";

`rev="refs/tags/${finalAttrs.version}"`
