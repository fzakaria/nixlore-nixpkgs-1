From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: configurable extra Python packages
Date: Sat, 24 May 2025 12:02:51 +0000
Message-ID: <409560.rc2105798710@nixpkgs.nixlore.dev>
In-Reply-To: <409560.patch.dbf5b9237600@nixpkgs.nixlore.dev>
References: <409560@nixpkgs.nixlore.dev> <409560.patch.dbf5b9237600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409560#discussion_r2105798710
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -29,7 +30,9 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      (python3.withPackages (
> -      p: with p; [

why? is auto formatting doing this?
