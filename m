From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pygame{,-ce}: unbreak on darwin
Date: Thu, 24 Apr 2025 18:27:04 +0000
Message-ID: <401206.rc2059010164@nixpkgs.nixlore.dev>
In-Reply-To: <401206.rc2057579235@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev> <401206.rc2057579235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206#discussion_r2059010164
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_classic_mixer_2_0/package.nix b/pkgs/by-name/sd/SDL2_classic_mixer_2_0/package.nix
> @@ -0,0 +1,8 @@
> +{
> +  SDL2_mixer_2_0,
> +  SDL2_classic_mixer,
> +}:
> +
> +SDL2_mixer_2_0.override {
> +  SDL2_mixer = SDL2_classic_mixer;
> +}

fair i guess. I did give the approve, just wanted to document this along the way.
