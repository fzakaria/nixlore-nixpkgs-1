From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add xdg-terminal
Date: Sat, 24 Feb 2024 14:31:42 +0000
Message-ID: <290860.rc1501563409@nixpkgs.nixlore.dev>
In-Reply-To: <290860.rc1501223307@nixpkgs.nixlore.dev>
References: <290860@nixpkgs.nixlore.dev> <290860.rc1501223307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290860#discussion_r1501563409
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -2,7 +2,7 @@
>  # docs deps
>  , libxslt, docbook_xml_dtd_412, docbook_xml_dtd_43, docbook_xsl, xmlto
>  # runtime deps
> -, resholve, bash, coreutils, dbus, file, gawk, glib, gnugrep, gnused, jq, nettools, procmail, procps, xdg-user-dirs
> +, resholve, bash, coreutils, dbus, file, gawk, glib, gnugrep, gnused, jq, lockfileProgs, nettools, procmail, procps, which, xdg-user-dirs

Thanksf for that catch! I think that crept in in the merge. BTW I've also removed `fetchpatch` from the inputs as that function is not currently used. Can always be added back in later if needed. Hope everything is correct now. Many thanks!
