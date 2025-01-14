From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.14.0 -> 0.15.0
Date: Tue, 14 Jan 2025 15:41:57 +0000
Message-ID: <373582.rc1915081126@nixpkgs.nixlore.dev>
In-Reply-To: <373582.rc1915043877@nixpkgs.nixlore.dev>
References: <373582@nixpkgs.nixlore.dev> <373582.rc1915043877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373582#discussion_r1915081126
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -43,16 +44,16 @@ let
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "alacritty";
> -  version = "0.14.0";
> +  version = "0.15.0";
>  
>    src = fetchFromGitHub {
>      owner = "alacritty";
>      repo = pname;

If you have nitpick changes like that, could you just push them directly to the pr in question? This saves another review round trip on both ends.
