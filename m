From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tclPackages: init
Date: Tue, 08 Oct 2024 13:54:32 +0000
Message-ID: <344716.rc1791926685@nixpkgs.nixlore.dev>
In-Reply-To: <344716.rc1791903463@nixpkgs.nixlore.dev>
References: <344716@nixpkgs.nixlore.dev> <344716.rc1791903463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344716#discussion_r1791926685
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/critcl/default.nix b/pkgs/development/tcl-modules/critcl/default.nix
> @@ -1,10 +1,11 @@
>  { lib

Oh I get it now, you mean that I should put package.nix in `by-name` even if there is a custom callPackage. Makes sense.

edit: we commented simultaneously, I saw your reply now. then I'll leave it as is
