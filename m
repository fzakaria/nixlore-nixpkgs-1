From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: remove obsolete Darwin cruft
Date: Mon, 27 Jan 2025 01:32:08 +0000
Message-ID: <371316.rc1929919152@nixpkgs.nixlore.dev>
In-Reply-To: <371316.rc1929901210@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev> <371316.rc1929901210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316#discussion_r1929919152
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -64,10 +60,9 @@ let
>            "man"
>          ];
>  
> -        nativeBuildInputs = lib.optionals needsAutogen [
> +        nativeBuildInputs = [
>            autoconf
>            libtool
> -          python3

I swear this was building for me before. Will look into it later.
