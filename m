From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: add man pages
Date: Sat, 02 Dec 2023 03:53:20 +0000
Message-ID: <270939.rc1412716288@nixpkgs.nixlore.dev>
In-Reply-To: <270939.patch.4dae8d701695@nixpkgs.nixlore.dev>
References: <270939@nixpkgs.nixlore.dev> <270939.patch.4dae8d701695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270939#discussion_r1412716288
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> +  outputs = [ "man" "out" ];

The first argument from output list is the default one - not the "out".

Yay! Obsessed Formatting Nitpickers are useful sometimes!
