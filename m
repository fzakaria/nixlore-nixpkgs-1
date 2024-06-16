From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sun, 16 Jun 2024 12:32:35 +0000
Message-ID: <320146.rc1641834502@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1641595698@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1641595698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1641834502
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "simplemoji";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SergioRibera";
> +    repo = pname;

`pname` and the repository name are not inherently connected. While they happen to be the same in this case, one is not a function of the other.
