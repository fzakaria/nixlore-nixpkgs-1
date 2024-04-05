From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Fri, 05 Apr 2024 15:01:24 +0000
Message-ID: <288841.rc1553819283@nixpkgs.nixlore.dev>
In-Reply-To: <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1553819283
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inochi2d/support-url.patch b/pkgs/applications/misc/inochi2d/support-url.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/source/creator/config.d
> ++++ b/source/creator/config.d
> +@@ -30,7 +30,7 @@ enum INC_BANNER_ARTIST_PAGE = "https://mastodon.art/@nighteden";
> + /**
> +     URI for bug reports, for unofficial builds this SHOULD be changed.
> + */
> +-enum INC_BUG_REPORT_URI = "https://github.com/Inochi2D/inochi-creator/issues/new?assignees=&labels=bug&template=bug-report.yml&title=%5BBUG%5D";
> ++enum INC_BUG_REPORT_URI = "https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=0.kind%3A+bug&projects=&template=bug_report.md&title=inochi-creator:";

Perhaps assign the maintainers automatically.
