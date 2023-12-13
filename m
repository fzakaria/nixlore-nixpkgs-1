From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.chapterskip: Add missing metadata
Date: Wed, 13 Dec 2023 10:59:08 +0000
Message-ID: <273862.rc1425190293@nixpkgs.nixlore.dev>
In-Reply-To: <273862.rc1424777047@nixpkgs.nixlore.dev>
References: <273862@nixpkgs.nixlore.dev> <273862.rc1424777047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273862#discussion_r1425190293
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/chapterskip.nix b/pkgs/applications/video/mpv/scripts/chapterskip.nix
> @@ -14,7 +14,13 @@ buildLua {
> [...]
>    meta = {
> +    description = "Automatically skips chapters based on title";
> +    longDescription = ''
> +    MPV script that skips chapters based on their title, categorized using regexes.
> +    The set of skipped categories can be configured globally, or by an auto-profile.
> +    '';
>      homepage = "https://github.com/po5/chapterskip";
> +    license = lib.licenses.unfree;  # po5/chapterskip#10

Done!  Though I thought it was a common-enough shortening that IDEs usually interpret those as links (both Spacemacs and VS Code do, for instance)
