From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: 6.2.1 -> 7.0.7
Date: Sun, 25 May 2025 10:25:41 +0000
Message-ID: <409197.rc2106156299@nixpkgs.nixlore.dev>
In-Reply-To: <409197.patch.beaafeedf62f@nixpkgs.nixlore.dev>
References: <409197@nixpkgs.nixlore.dev> <409197.patch.beaafeedf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409197#discussion_r2106156299
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeek/package.nix b/pkgs/by-name/ze/zeek/package.nix
> @@ -103,19 +51,13 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  passthru = {
> -    inherit broker;

This was used somewhere, see the CI log
