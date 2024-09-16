From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube-viewer: clean up package a bit
Date: Mon, 16 Sep 2024 04:17:17 +0000
Message-ID: <342146.rc1760511659@nixpkgs.nixlore.dev>
In-Reply-To: <342146.patch.602a8585576f@nixpkgs.nixlore.dev>
References: <342146@nixpkgs.nixlore.dev> <342146.patch.602a8585576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342146#discussion_r1760511659
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube-viewer/package.nix b/pkgs/by-name/pe/peertube-viewer/package.nix
> @@ -23,5 +22,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://gitlab.com/peertube-viewer/peertube-viewer-rs";
>      license = licenses.agpl3Only;
>      maintainers = with maintainers; [ haruki7049 ];
> +    mainProgram = peertube-viewer-rs;

Doesn't eval.

```suggestion
    mainProgram = "peertube-viewer-rs";
```
