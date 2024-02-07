From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxSVG: fix build failure against `gcc-13`
Date: Wed, 07 Feb 2024 23:25:32 +0000
Message-ID: <287078.rc1482224878@nixpkgs.nixlore.dev>
In-Reply-To: <287078.rc1482220586@nixpkgs.nixlore.dev>
References: <287078@nixpkgs.nixlore.dev> <287078.rc1482220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287078#discussion_r1482224878
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-rkcykfjQpf6voGzScMgmxr6tS86yud1vzs8tt8JeJII=";
>    };
>  
> +  postPatch = ''

AFAIU sourceforge does not provide downloadable patches :(
