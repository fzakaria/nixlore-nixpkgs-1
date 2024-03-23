From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csdevkit: init at 1.4.28
Date: Sat, 23 Mar 2024 09:08:45 +0000
Message-ID: <295101.rc1536600578@nixpkgs.nixlore.dev>
In-Reply-To: <295101.patch.42592a7c7856@nixpkgs.nixlore.dev>
References: <295101@nixpkgs.nixlore.dev> <295101.patch.42592a7c7856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295101#discussion_r1536600578
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2810,6 +2810,7 @@ let
>        ms-ceintl = callPackage ./language-packs.nix { }; # non-English language packs
>  
>        ms-dotnettools.csharp = callPackage ./ms-dotnettools.csharp { };
> +      ms-dotnettools.csdevkit = callPackage ./ms-dotnettools.csdevkit { };

```suggestion
      ms-dotnettools.csdevkit = callPackage ./ms-dotnettools.csdevkit { };
```
Alphabetical order is wrong.

.csh
.csd

d is before h.
