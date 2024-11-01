From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexit: init at version 2.16.5
Date: Fri, 01 Nov 2024 11:33:49 +0000
Message-ID: <271345.rc1825723618@nixpkgs.nixlore.dev>
In-Reply-To: <271345.patch.376c67164cd1@nixpkgs.nixlore.dev>
References: <271345@nixpkgs.nixlore.dev> <271345.patch.376c67164cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271345#discussion_r1825723618
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexit/package.nix b/pkgs/by-name/la/latexit/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  meta = with lib; {
> +    description = "Graphical interface for LaTeX";
> +    longDescription = ''Should LaTeXiT be categorized, it would be an equation editor. This is not the plain truth, since LaTeXiT is "simply" a graphical interface above a LaTeX engine. However, its large set of features is a reason to see it as an editor; this is the goal in fact'';
> +    homepage = "https://www.chachatelier.fr/latexit/";
> +    changelog = "https://pierre.chachatelier.fr/latexit/downloads/latexit-changelog-en.html#version-${version}";
> +    license = licenses.cecill20;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ samuel-martineau ];

```suggestion
  meta = {
    description = "Graphical interface for LaTeX";
    longDescription = ''Should LaTeXiT be categorized, it would be an equation editor. This is not the plain truth, since LaTeXiT is "simply" a graphical interface above a LaTeX engine. However, its large set of features is a reason to see it as an editor; this is the goal in fact'';
    homepage = "https://www.chachatelier.fr/latexit/";
    changelog = "https://pierre.chachatelier.fr/latexit/downloads/latexit-changelog-en.html#version-${version}";
    license = lib.licenses.cecill20;
    platforms = lib.platforms.darwin;
    maintainers = with lib.maintainers; [ samuel-martineau ];
```
