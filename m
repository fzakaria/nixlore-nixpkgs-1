From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Fri, 08 Mar 2024 11:25:23 +0000
Message-ID: <294019.rc1517595154@nixpkgs.nixlore.dev>
In-Reply-To: <294019.patch.7d61bb198f71@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev> <294019.patch.7d61bb198f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#discussion_r1517595154
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -92,6 +92,155 @@ writeShellScript "evaluate-my-file.sh" ''
> [...]
> +`extraConfig` (Attribute set, _optional_)
> +
> +: Additional key/value pairs to be added verbatim to the desktop file. Attributes need to be prefixed with 'X-'.
> +
> +::: {.example #ex-makeDesktopItem}
> +# Usage of `makeDesktopItem`
> +
> +Write a desktop file `/nix/store/<store path>/my-program.desktop` to the Nix store.

Ideally it would be nicer to have an example that would work if someone decided to run this and use it - would it be possible to craft an example for the `hello` package, for example? The example doesn't need to use all the properties, but if someone decides to use the output to actually run the `hello` package, things should work.

If not, we can leave this generic example.
