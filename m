From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: 1.6.65 -> 2.0.05
Date: Mon, 25 Aug 2025 22:35:11 +0000
Message-ID: <420657.rc2299288206@nixpkgs.nixlore.dev>
In-Reply-To: <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
References: <420657@nixpkgs.nixlore.dev> <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420657#discussion_r2299288206
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
> @@ -40,16 +86,28 @@ maven.buildMavenPackage {
> [...]
> -      forge-adventure/target/forge-adventure-${version}-jar-with-dependencies.jar \
> +      adventure-editor/target/adventure-editor-jar-with-dependencies.jar \
>        forge-gui/res \
>        $out/share/forge
> +    cp adventure-editor/target/adventure-editor.sh $out/share/forge/forge-adventure-editor.sh
> +
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/* $out/share/applications/

```suggestion
```
