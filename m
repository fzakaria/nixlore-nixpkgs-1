From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 08:12:51 +0000
Message-ID: <387642.rc1988649525@nixpkgs.nixlore.dev>
In-Reply-To: <387642.rc1988570953@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.rc1988570953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r1988649525
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/load-extended-modules.patch b/pkgs/servers/mail/dovecot/load-extended-modules.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/src/config/config-parser.h
> ++++ b/src/config/config-parser.h
> +@@ -1,7 +1,7 @@
> + #ifndef CONFIG_PARSER_H
> + #define CONFIG_PARSER_H
> + 
> +-#define CONFIG_MODULE_DIR MODULEDIR"/settings"
> ++#define CONFIG_MODULE_DIR "/run/current-system/sw/lib/dovecot/modules/settings"

> Is there a public link to the mailing list post? Perhaps it would be nice to add a comment in the nix file to revisit this from time to time?

https://dovecot.org/mailman3/archives/list/dovecot@dovecot.org/thread/P5LEA7GX463F5VHWXNAFEX5Z25BOC2UJ/

Feel free to add more information if I missed something or didn't explain it well to them.
