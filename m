From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Sat, 14 Dec 2024 18:06:28 +0000
Message-ID: <358030.rc1885215478@nixpkgs.nixlore.dev>
In-Reply-To: <358030.rc1885212530@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev> <358030.rc1885212530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#discussion_r1885215478
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "vuetorrent";
> +  version = "2.18.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "VueTorrent";
> +    repo = "VueTorrent";
> +    rev = "refs/tags/v${version}";

On a recent enough nixpkgs, which includes #355973.
