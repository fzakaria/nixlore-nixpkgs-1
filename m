From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Tue, 20 Aug 2024 18:38:50 +0000
Message-ID: <334700.rc1723783553@nixpkgs.nixlore.dev>
In-Reply-To: <334700.rc1722853661@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.rc1722853661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1723783553
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = stdenv.mkDerivation {
> +    inherit name version;
> +    src = fetchFromGitHub {
> +      owner = "cloudsftp";
> +      repo = "reSnap";
> +      rev = "v${version}";
> +      hash = "sha256-thVyf1gTDPLQVtZKoWL7SGiWI++ICWqmF/Ar57I3WP8=";
> +    };

I don't think the overhead would be that big in this case as it takes about the same time, but it's good to make it a habit to only include what you need.
