From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] penpot-desktop: 0.10.0 -> 0.11.0
Date: Wed, 19 Mar 2025 10:44:54 +0000
Message-ID: <388752.rc2003014274@nixpkgs.nixlore.dev>
In-Reply-To: <388752.patch.1bd48d775944@nixpkgs.nixlore.dev>
References: <388752@nixpkgs.nixlore.dev> <388752.patch.1bd48d775944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388752#discussion_r2003014274
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
> @@ -105,7 +98,7 @@ buildNpmPackage rec {
>    meta = {
>      changelog = "https://github.com/author-more/penpot-desktop/releases/tag/v${version}";
>      inherit description;
> -    homepage = "https://github.com/author-more/penpot.desktop";
> +    homepage = "https://github.com/author-more/penpot-desktop";
>      license = lib.licenses.agpl3Only;
>      maintainers = with lib.maintainers; [ ntbbloodbath ];
>      platforms = electron.meta.platforms;

```suggestion
    platforms = electron.meta.platforms;
    badPlatforms = lib.platforms.darwin;
```
