From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: parameterize native compilation patch
Date: Fri, 08 Nov 2024 01:04:35 +0000
Message-ID: <353137.rc1833564620@nixpkgs.nixlore.dev>
In-Reply-To: <353137.rc1828207731@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev> <353137.rc1828207731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137#discussion_r1833564620
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -75,6 +75,9 @@ in
>      variant = "mainline";
>      rev = "28.2";
>      hash = "sha256-4oSLcUDR0MOEt53QOiZSVU8kPJ67GwugmBxdX3F15Ag=";
> +    templateNativeCompDriverOptionsPatch = builtins.path {

Done.
