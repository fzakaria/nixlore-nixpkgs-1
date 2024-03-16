From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swww: cleanup
Date: Sat, 16 Mar 2024 19:04:37 +0000
Message-ID: <296423.rc1527223392@nixpkgs.nixlore.dev>
In-Reply-To: <296423.patch.81c6ae3aceb6@nixpkgs.nixlore.dev>
References: <296423@nixpkgs.nixlore.dev> <296423.patch.81c6ae3aceb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296423#discussion_r1527223392
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
> @@ -14,12 +14,12 @@ rustPlatform.buildRustPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "LGFae";
> -    repo = pname;
> -    rev = "refs/tags/v${version}";

We can keep this.
