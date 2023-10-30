From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 13:55:28 +0000
Message-ID: <262650.rc1376264041@nixpkgs.nixlore.dev>
In-Reply-To: <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376264041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -37,13 +32,15 @@ let
>  
>    javafxModules = [ "base" "controls" "media" "swing" "web" "fxml" "graphics" ];
>  
> +  appClasspath = "share/${pname}";

We don't need to put this onto a variable
