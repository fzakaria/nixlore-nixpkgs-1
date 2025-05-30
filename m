From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 21:14:50 +0000
Message-ID: <412473.rc2116672675@nixpkgs.nixlore.dev>
In-Reply-To: <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116672675
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "pokemon-colorscripts";
> +  version = "2024-10-19-8fab453";
> +
> +  src = fetchFromGitLab {
> +    owner = "phoneybadger";
> +    repo = "pokemon-colorscripts";
> +    rev = "8fab453f15eeb20cbae61e297698e2a892a690b9";
> +    sha256 = "19bybxbdid0xf92sz4w8i0rcjf0xr0v0yjrchnbjvvddfaj6d9c0";

Please use the newer SRI-hash, `hash = "..."`:
- #325892
