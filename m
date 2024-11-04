From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skeditor: add desktopitem
Date: Mon, 04 Nov 2024 17:01:17 +0000
Message-ID: <352836.rc1828070628@nixpkgs.nixlore.dev>
In-Reply-To: <352836.patch.dfe0572495c3@nixpkgs.nixlore.dev>
References: <352836@nixpkgs.nixlore.dev> <352836.patch.dfe0572495c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352836#discussion_r1828070628
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -22,13 +25,44 @@ buildDotnetModule rec {
> [...]
>    passthru.updateScript = ./update.sh;
>  
>    meta = {
>      description = "App for editing Skript files";
>      homepage = "https://github.com/SkEditorTeam/SkEditor";
>      changelog = "https://github.com/SkEditorTeam/SkEditor/releases/tag/v${version}";
>      license = lib.licenses.mit;
> +    main-program = "SkEditor";

```suggestion
    mainProgram = "SkEditor";
```
