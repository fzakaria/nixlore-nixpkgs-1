From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Fri, 08 Mar 2024 11:19:16 +0000
Message-ID: <294019.rc1517589517@nixpkgs.nixlore.dev>
In-Reply-To: <294019.patch.7d61bb198f71@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.patch.7d61bb198f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1517589517
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -92,6 +92,155 @@ writeShellScript "evaluate-my-file.sh" ''
> [...]
> +  Note that this is not supported until version 1.5, which the `desktop-file-utils` in Nixpkgs does not support.
> +
> +`extraConfig` (Attribute set, _optional_)
> +
> +: Additional key/value pairs to be added verbatim to the desktop file. Attributes need to be prefixed with 'X-'.
> +
> +::: {.example #ex-makeDesktopItem}
> +# Usage of `makeDesktopItem`

```suggestion
#### Examples {#trivial-builder-makeDesktopItem-examples}

::: {.example #ex-makeDesktopItem}
# Usage of `makeDesktopItem`
```
