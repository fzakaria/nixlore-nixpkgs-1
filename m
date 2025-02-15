From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openomf: init at 0.8.1
Date: Sat, 15 Feb 2025 23:27:47 +0000
Message-ID: <382398.rc1957208605@nixpkgs.nixlore.dev>
In-Reply-To: <382398.patch.fafba57b31e9@nixpkgs.nixlore.dev>
References: <382398@nixpkgs.nixlore.dev> <382398.patch.fafba57b31e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382398#discussion_r1957208605
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openomf/package.nix b/pkgs/by-name/op/openomf/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    unzip -j ${assets} -d $out/share/games/openomf
> +    unzip -p ${icons} omf-logo/omf-256x256.png > $out/share/icons/hicolor/256x256/apps/org.openomf.OpenOMF.png
> +    install -Dm644 $src/resources/flatpak/org.openomf.OpenOMF.desktop $out/share/applications/org.openomf.OpenOMF.desktop
> +  '';
> +
> +  meta = {
> +    description = "One Must Fall 2097 Remake";
> +    homepage = "https://github.com/omf2097/openomf";

```suggestion
    homepage = "https://github.com/omf2097/openomf";
    changelog = "https://github.com/omf2097/openomf/releases/tag/${version}/CHANGELOG.md"
```
