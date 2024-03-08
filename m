From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Fri, 08 Mar 2024 15:44:36 +0000
Message-ID: <294019.rc1517891473@nixpkgs.nixlore.dev>
In-Reply-To: <294019.rc1517593571@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.rc1517593571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1517891473
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -92,6 +92,155 @@ writeShellScript "evaluate-my-file.sh" ''
> [...]
> +  genericName = "Video Player";
> +  noDisplay = false;
> +  comment = "Cool video player";
> +  icon = "/path/to/icon";
> +  onlyShowIn = [ "KDE" ];
> +  dbusActivatable = true;
> +  tryExec = "myprogram";
> +  exec = "myprogram --someflag";

If you think it's important to document this, please do! When searching for usage of `makeDesktopItem` across Nixpkgs, I found many cases that don't actually use the full path, so I was unsure.
