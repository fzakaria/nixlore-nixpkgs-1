From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mudlet: Fix build on darwin
Date: Sun, 21 Jan 2024 00:02:27 +0000
Message-ID: <281657.rc1460693248@nixpkgs.nixlore.dev>
In-Reply-To: <281657.rc1457857455@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev> <281657.rc1457857455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657#discussion_r1460693248
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -64,6 +65,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
>    };
>  
> +  patches = [
> +    ./darwin-AppKit.patch

I believe Wegank already fixed this in https://github.com/NixOS/nixpkgs/pull/281657/commits/94b3f101bcc43e5bbd82eebb194c7db6d27a760f
