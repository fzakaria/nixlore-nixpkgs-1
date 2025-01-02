From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-rss : Cleanup, better tests, mark plugins as broken
Date: Thu, 02 Jan 2025 12:42:59 +0000
Message-ID: <367736.rc1900841873@nixpkgs.nixlore.dev>
In-Reply-To: <367736.rc1900477691@nixpkgs.nixlore.dev>
References: <367736@nixpkgs.nixlore.dev> <367736.rc1900477691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367736#discussion_r1900841873
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
> @@ -30,13 +30,13 @@ stdenv.mkDerivation rec {
> [...]
> +    tests = { inherit (nixosTests) tt-rss; };
>      updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
>    };
>  
>    meta = with lib; {
>      description = "Web-based news feed (RSS/Atom) aggregator";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl3;

I don't see a "or later" clause in the [COPYING file](https://git.tt-rss.org/fox/tt-rss.git/tree/COPYING).
