From: "99jte" <99jte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix khelpcenter manpages
Date: Fri, 21 Mar 2025 19:47:56 +0000
Message-ID: <389602.rc2008236230@nixpkgs.nixlore.dev>
In-Reply-To: <389602.rc1994992194@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev> <389602.rc1994992194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602#discussion_r2008236230
X-GitHub-Login: 99jte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/khelpcenter/default.nix b/pkgs/kde/gear/khelpcenter/default.nix
> @@ -2,13 +2,22 @@
> [...]
>  }:
>  mkKdeDerivation {
>    pname = "khelpcenter";
>  
>    extraBuildInputs = [
>      qtwebengine
>      xapian
> +    man-db

Thanks, I (think I've) done what I intended to do in the newer verion. Though I'm new to this admittedly I'm not certain about the interplay of the KDE plugin system and nix.
