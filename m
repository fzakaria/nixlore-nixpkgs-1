From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equi{cord,bop}: build from git revisions again
Date: Sun, 06 Apr 2025 16:53:07 +0000
Message-ID: <396597.rc2030203967@nixpkgs.nixlore.dev>
In-Reply-To: <396597.rc2030203180@nixpkgs.nixlore.dev>
References: <396597@nixpkgs.nixlore.dev> <396597.rc2030203180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396597#discussion_r2030203967
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
> @@ -28,8 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "Equicord";
>      repo = "Equibop";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-lDDGZUpW9LU5S/gzNJFIuVIk08pQlQLK07RwuzcYyjg=";
> +    rev = "5bc3d25827207703a094dfc4ab8d5b0e038d72e0";

Good catch, amending
