From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: weekly.2023.44 -> 0.4.3
Date: Tue, 05 Dec 2023 19:07:52 +0000
Message-ID: <272219.rc1416162832@nixpkgs.nixlore.dev>
In-Reply-To: <272219.rc1415630667@nixpkgs.nixlore.dev>
References: <272219@nixpkgs.nixlore.dev> <272219.rc1415630667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272219#discussion_r1416162832
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -30,8 +30,8 @@ let
>    markdown = fetchFromGitHub {
>      owner = "vlang";
>      repo = "markdown";
> -    rev = "61c47ea0a6c0c79e973a119dcbab3b8fdd0973ca";
> -    hash = "sha256-XBD30Pc9CGXzU1Gy6U0pDpTozYVwfgAvZRjIsnXp8ZM=";
> +    rev = "0c280130cb7ec410b7d21810d1247956c15b72fc";
> +    hash = "sha256-Fmhkrg9DBiWxInostNp+WfA3V5GgEIs5+KIYrqZosqY=";

> Same as last comment. Not sure if it applies, but would be nice if we could pin to the release version as well.

This one (markdown) is more difficult to pin as there isn't a commit on the same date. Just one 2 weeks before, and one a week after. But the commit the week after (which is currently the latest) references the new version of V - "Compile cleanly with the latest V", so I've pinned that one (i.e. the latest).
