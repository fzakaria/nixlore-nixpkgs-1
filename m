From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: 3.4.2 -> 3.5.1
Date: Tue, 16 Apr 2024 12:21:45 +0000
Message-ID: <302361.rc1567262901@nixpkgs.nixlore.dev>
In-Reply-To: <302361.rc1567254089@nixpkgs.nixlore.dev>
References: <302361@nixpkgs.nixlore.dev> <302361.rc1567254089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302361#discussion_r1567262901
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
> @@ -42,11 +60,20 @@ stdenv.mkDerivation rec {
>      cp -r ./extensions $out/include/PythonQt
>    '';
>  
> +  fixupPhase = lib.optionalString stdenv.isDarwin ''

ok, thanks !
 I guess I should have used `postFixup` anyway.
