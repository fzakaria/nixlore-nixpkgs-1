From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fontmake: 3.9.0 -> 3.10.0
Date: Tue, 04 Feb 2025 23:57:37 +0000
Message-ID: <378123.rc1942060334@nixpkgs.nixlore.dev>
In-Reply-To: <378123.patch.a913073b66a7@nixpkgs.nixlore.dev>
References: <378123@nixpkgs.nixlore.dev> <378123.patch.a913073b66a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378123#discussion_r1942060334
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
> @@ -16,14 +16,14 @@
> [...]
> -  version = "3.9.0";
> +  version = "3.10.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "googlefonts";
>      repo = "fontmake";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
