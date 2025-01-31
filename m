From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shtris: init at 3.0.0
Date: Fri, 31 Jan 2025 16:00:54 +0000
Message-ID: <378057.rc1937538690@nixpkgs.nixlore.dev>
In-Reply-To: <378057.patch.0bbc1bae1b4f@nixpkgs.nixlore.dev>
References: <378057@nixpkgs.nixlore.dev> <378057.patch.0bbc1bae1b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378057#discussion_r1937538690
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shtris/package.nix b/pkgs/by-name/sh/shtris/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "Pure shell script (sh) that implements the Tetris game following the Tetris Guideline (2009)";
> +    homepage = "https://github.com/ContentsViewer/shtris";
> +    changelog = "https://github.com/ContentsViewer/shtris/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
> +    mainProgram = "tetris";

```suggestion
    mainProgram = "shtris";
```
