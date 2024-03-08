From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Fri, 08 Mar 2024 15:47:16 +0000
Message-ID: <294019.rc1517895164@nixpkgs.nixlore.dev>
In-Reply-To: <294019.rc1517574966@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.rc1517574966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1517895164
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
> +
> +This function is most often used with `mkDerivation.desktopItems` to add desktop items to a package.

I think ideally we would do both. I don't want to increase the scope of this PR to include adding content to `mkDerivation`'s docs, so that's why I asked to add the example here (and later we can reference the same example on `mkDerivation`'s docs).

If you don't want to add an example like this, feel free to skip this comment and I'll add when I do a pass on this part of the docs again.
