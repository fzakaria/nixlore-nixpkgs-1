From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Sat, 09 Mar 2024 10:02:40 +0000
Message-ID: <294019.rc1518547871@nixpkgs.nixlore.dev>
In-Reply-To: <294019.rc1517593571@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.rc1517593571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1518547871
X-GitHub-Login: Lurkki14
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

Changed these to full paths, also added a note about this.

Maybe a bigger PR that changes these to full paths treewide is also in order.
