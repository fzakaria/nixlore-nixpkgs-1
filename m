From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mudlet: Fix build on darwin
Date: Sun, 21 Jan 2024 00:20:16 +0000
Message-ID: <281657.rc1460694927@nixpkgs.nixlore.dev>
In-Reply-To: <281657.rc1457857455@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev> <281657.rc1457857455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657#discussion_r1460694927
X-GitHub-Login: pstn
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

I think this one just didn't get resolved because I was commenting on a line that wasn't there yet. Looks good to me know though.
