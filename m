From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add FSMRMP font package
Date: Sat, 30 Dec 2023 06:17:09 +0000
Message-ID: <277602.rc1438478600@nixpkgs.nixlore.dev>
In-Reply-To: <277602.r1799454372@nixpkgs.nixlore.dev>
References: <277602@nixpkgs.nixlore.dev> <277602.r1799454372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277602#discussion_r1438478600
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fsmrmp/default.nix b/pkgs/data/fonts/fsmrmp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, pkgs
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fsmrmp";
> +  version = "2023-08-24";
> +
> +  src = fetchgit {

Please use `fetchFromGitHub` instead
