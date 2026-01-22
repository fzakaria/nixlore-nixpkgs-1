From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 22 Jan 2026 15:15:42 +0000
Message-ID: <387158.rc2717349552@nixpkgs.nixlore.dev>
In-Reply-To: <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2717349552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,39 +3,200 @@
> [...]
> +    cp -r icons         $out
> +    cp -r manual        $out
> +
> +
> +    install -Dm 0755 ${smooth}/bin/smooth-translator $out/translator
> +
> +    install -Dm 444 metadata/org.freac.freac.desktop           $out/usr/share/applications/
> +    install -Dm 444 metadata/org.freac.freac.appdata.xml       $out/usr/share/metainfo/

```suggestion
    install -Dm 444 metadata/org.freac.freac.desktop           $out/share/applications/
    install -Dm 444 metadata/org.freac.freac.appdata.xml       $out/share/metainfo/
```
