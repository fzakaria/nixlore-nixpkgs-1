From: "Relms12345" <Relms12345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.7 -> 1.2.10
Date: Wed, 23 Apr 2025 00:11:24 +0000
Message-ID: <400692.rc2055066529@nixpkgs.nixlore.dev>
In-Reply-To: <400692.rc2053588137@nixpkgs.nixlore.dev>
References: <400692@nixpkgs.nixlore.dev> <400692.rc2053588137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400692#discussion_r2055066529
X-GitHub-Login: Relms12345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -73,6 +75,8 @@ stdenv.mkDerivation rec {
>        qtbase
>        sqlite
>        taglib
> +      sparsehash
> +      rapidjson

`sparsehash` is for reading tags from music streams and `rapidjson` is for Discord Rich Presence support, both features added in 1.2.8
