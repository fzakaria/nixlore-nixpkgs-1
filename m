From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whistle: init at 2.9.58
Date: Wed, 25 Oct 2023 06:21:36 +0000
Message-ID: <262853.rc1371212566@nixpkgs.nixlore.dev>
In-Reply-To: <262853.patch.ba13d73b9740@nixpkgs.nixlore.dev>
References: <262853@nixpkgs.nixlore.dev> <262853.patch.ba13d73b9740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262853#discussion_r1371212566
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whistle/package.nix b/pkgs/by-name/wh/whistle/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "whistle";
> +  version = "2.9.58";
> +
> +  src = fetchFromGitHub {
> +    owner = "avwo";
> +    repo = "whistle";
> +    rev = "7dd832d925422ae30efe3d26e78eb8dc73a34a7b"; # release not tagged

There is a `v2.9.58` tag: https://github.com/avwo/whistle/tree/v2.9.58 ?
