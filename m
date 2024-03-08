From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Fri, 08 Mar 2024 11:18:10 +0000
Message-ID: <294019.rc1517588417@nixpkgs.nixlore.dev>
In-Reply-To: <294019.patch.7d61bb198f71@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.patch.7d61bb198f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1517588417
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -92,6 +92,155 @@ writeShellScript "evaluate-my-file.sh" ''
>  ```
>  ::::
>  
> +### `makeDesktopItem` {#trivial-builder-makeDesktopItem}
> +
> +Write an [XDG desktop file](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html) to the Nix store.

This link points to version 1.5 of  the spec. Is there a link that is guaranteed to always go to version 1.4? It would also be important to say that `makeDesktopItem` follows version 1.4.
