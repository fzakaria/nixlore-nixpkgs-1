From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsv: remove
Date: Wed, 29 Jan 2025 09:02:16 +0000
Message-ID: <377107.rc1933496963@nixpkgs.nixlore.dev>
In-Reply-To: <377107.rc1933043402@nixpkgs.nixlore.dev>
References: <377107@nixpkgs.nixlore.dev> <377107.rc1933043402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377107#discussion_r1933496963
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1522,6 +1522,7 @@ mapAliases {
>    xonsh-unwrapped = python3Packages.xonsh; # Added 2024-06-18
>    xplayer = throw "xplayer has been removed as the upstream project was archived"; # Added 2024-12-27
>    xprite-editor = throw "'xprite-editor' has been removed due to lack of maintenance upstream. Consider using 'pablodraw' or 'aseprite' instead"; # Added 2024-09-14
> +  xsv = throw "'xsv' has been removed due to lack of upstream maintenance";

IMHO it makes more sense to get this PR in first and change the alias in your xan PR. We haven't packaged xan yet. :)
