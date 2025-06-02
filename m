From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Mon, 02 Jun 2025 22:01:47 +0000
Message-ID: <413294.rc2122237709@nixpkgs.nixlore.dev>
In-Reply-To: <413294.rc2122201544@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev> <413294.rc2122201544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#discussion_r2122237709
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
> @@ -65,5 +65,4 @@ stdenv.mkDerivation rec {
>      platforms = lib.intersectLists platforms.linux liburcu.meta.platforms;
>      maintainers = [ maintainers.bjornfor ];
>    };
> -

Sorry if I'm crossing a line here, but I read each commit and when I see a version bump with 50% increase in hunks, just to add a (misplaced) blank line, I react.
