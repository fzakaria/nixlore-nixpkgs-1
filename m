From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dqlite: fix build
Date: Sun, 08 Jun 2025 10:34:22 +0000
Message-ID: <414922.rc2134613475@nixpkgs.nixlore.dev>
In-Reply-To: <414922.rc2134600941@nixpkgs.nixlore.dev>
References: <414922@nixpkgs.nixlore.dev> <414922.rc2134600941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414922#discussion_r2134613475
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dq/dqlite/package.nix b/pkgs/by-name/dq/dqlite/package.nix
> @@ -22,6 +23,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7ou077ozbpH21PcvEEcprr4UYJ/X398Ph9dh5C3YyBQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

This is reasonable but I wonder what's the difference between 1.0 and 2.0.
