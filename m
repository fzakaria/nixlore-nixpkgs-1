From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix version
Date: Wed, 27 Mar 2024 11:33:14 +0000
Message-ID: <296121.rc1540939168@nixpkgs.nixlore.dev>
In-Reply-To: <296121.rc1540916355@nixpkgs.nixlore.dev>
References: <296121@nixpkgs.nixlore.dev> <296121.rc1540916355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296121#discussion_r1540939168
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -19,7 +19,7 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "kanidm";
> -  version = "1.1.0-rc.16";
> +  version = "1.1.0-rc.16-unstable-2024-03-02";

I’m not sure what git hash that is, but this package has already moved again. https://github.com/NixOS/nixpkgs/pull/299080
