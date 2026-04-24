From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-user-stars: init at 0-unstable-2021-11-15
Date: Fri, 24 Apr 2026 14:38:41 +0000
Message-ID: <413191.rc3138412176@nixpkgs.nixlore.dev>
In-Reply-To: <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
References: <413191@nixpkgs.nixlore.dev> <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413191#discussion_r3138412176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-user-stars/package.nix b/pkgs/by-name/gh/gh-user-stars/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "korosuke613";
> +    repo = "gh-user-stars";
> +    rev = "1829ccdb28159e4924a22e533a5d8b81698dc218";
> +    hash = "sha256-lXuoBbxd6bViMXpSiDxOoGuLCzrk2YmRotIBjKxmWrA=";
> +  };
> +
> +  propagatedBuildInput = with pkgs; [

Please wrap the scripts instead of propagating all deps up.
