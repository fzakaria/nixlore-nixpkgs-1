From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skeditor: add desktopitem
Date: Mon, 04 Nov 2024 17:02:10 +0000
Message-ID: <352836.rc1828071975@nixpkgs.nixlore.dev>
In-Reply-To: <352836.patch.dfe0572495c3@nixpkgs.nixlore.dev>
References: <352836@nixpkgs.nixlore.dev> <352836.patch.dfe0572495c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352836#discussion_r1828071975
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -22,13 +25,44 @@ buildDotnetModule rec {
> [...]
> +    icoFileToHiColorTheme SkEditor/Assets/SkEditor.ico skeditor $out
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      desktopName = "SkEditor";
> +      exec = meta.main-program;

```suggestion
      exec = meta.mainProgram;
```
