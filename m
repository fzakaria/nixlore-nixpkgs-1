From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Fri, 08 Mar 2024 13:23:58 +0000
Message-ID: <294019.rc1517713562@nixpkgs.nixlore.dev>
In-Reply-To: <294019.rc1517577047@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.rc1517577047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1517713562
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -92,6 +92,155 @@ writeShellScript "evaluate-my-file.sh" ''
> [...]
>  
> +### `makeDesktopItem` {#trivial-builder-makeDesktopItem}
> +
> +Write an [XDG desktop file](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html) to the Nix store.
> +
> +This function is most often used with `mkDerivation.desktopItems` to add desktop items to a package.
> +
> +`makeDesktopItem` takes an attribute set according to the [XDG specification](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#recognized-keys), with the following possible values:

How should we list the type for each field in that case?
