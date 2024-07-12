From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: maintainer update
Date: Fri, 12 Jul 2024 10:04:42 +0000
Message-ID: <326329.rc1675626723@nixpkgs.nixlore.dev>
In-Reply-To: <326329.patch.39103842ab61@nixpkgs.nixlore.dev>
References: <326329@nixpkgs.nixlore.dev> <326329.patch.39103842ab61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326329#discussion_r1675626723
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -100,4 +100,14 @@ buildFHSEnv rec {
>      export LD_LIBRARY_PATH=${lib.makeLibraryPath [ncurses5]}:$LD_LIBRARY_PATH
>      exec "$@"
>    '';
> +
> +  meta = with lib; {

Better to avoid `with lib`
