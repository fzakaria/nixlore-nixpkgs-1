From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.7 -> 1.2.10
Date: Tue, 22 Apr 2025 08:15:36 +0000
Message-ID: <400692.rc2053588137@nixpkgs.nixlore.dev>
In-Reply-To: <400692.patch.4b6cffea2d3b@nixpkgs.nixlore.dev>
References: <400692@nixpkgs.nixlore.dev> <400692.patch.4b6cffea2d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400692#discussion_r2053588137
X-GitHub-Login: acid-bong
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

and what are these for?
