From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: add withSystemd option
Date: Sun, 11 May 2025 08:19:07 +0000
Message-ID: <406101.rc2083449396@nixpkgs.nixlore.dev>
In-Reply-To: <406101.patch.b287bc0d15fd@nixpkgs.nixlore.dev>
References: <406101@nixpkgs.nixlore.dev> <406101.patch.b287bc0d15fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406101#discussion_r2083449396
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -131,6 +132,10 @@ stdenv.mkDerivation rec {
>        rm -rf $out/share/metainfo
>      '';
>  
> +  passthru = {
> +    features = { inherit enableRDW withSystemd; };

not a review comment,

is this passthru.features documented anywhere? I only see a few uses of it in nixpkgs
