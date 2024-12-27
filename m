From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Fri, 27 Dec 2024 19:00:15 +0000
Message-ID: <365766.rc1898673067@nixpkgs.nixlore.dev>
In-Reply-To: <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev> <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#discussion_r1898673067
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -29,6 +42,7 @@ python3Packages.buildPythonApplication rec {
>    nativeBuildInputs = [ glibcLocales ];
>  
>    dependencies =
> +

```suggestion
```
