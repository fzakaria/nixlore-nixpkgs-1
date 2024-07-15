From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdtray: fix PATH handling, move to by-name
Date: Mon, 15 Jul 2024 14:04:47 +0000
Message-ID: <327363.rc1677888515@nixpkgs.nixlore.dev>
In-Reply-To: <327363.rc1677836889@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev> <327363.rc1677836889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363#discussion_r1677888515
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "birdtray";
> +  version = "1.11.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "gyunaev";
> +    repo = pname;

_I_ didn't use this. I didn't change anything outside of the context of this PR, as people nit about minimal diffs etc etc.
