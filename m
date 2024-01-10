From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: Fix missing qtwayland
Date: Wed, 10 Jan 2024 19:01:08 +0000
Message-ID: <280037.rc1447807634@nixpkgs.nixlore.dev>
In-Reply-To: <280037.rc1447738201@nixpkgs.nixlore.dev>
References: <280037@nixpkgs.nixlore.dev> <280037.rc1447738201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280037#discussion_r1447807634
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -23,6 +23,7 @@
>  , libxslt
>  , nlohmann_json
>  , pugixml
> +, qt6
>  , qtbase
>  , qtmultimedia

Updated!
