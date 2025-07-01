From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix darwin build
Date: Tue, 01 Jul 2025 08:21:51 +0000
Message-ID: <421260.rc2176794710@nixpkgs.nixlore.dev>
In-Reply-To: <421260.rc2176712398@nixpkgs.nixlore.dev>
References: <421260@nixpkgs.nixlore.dev> <421260.rc2176712398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421260#discussion_r2176794710
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -389,6 +389,10 @@ rec {
>          url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=1009196;filename=lua_fixed_hash.patch;msg=45";
>          sha256 = "sha256-FTu1eRd3AUU7IRs2/7e7uwHuvZsrzTBPypbcEZkU7y4=";
>        })
> +      # LuaJIT version number was already truncated by TexLive from

Fair enough: could you just explain how you chose version 2.1.367 of LuaJIT?
