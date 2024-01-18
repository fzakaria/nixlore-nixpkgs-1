From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fsharp: update vscode and cli tools
Date: Thu, 18 Jan 2024 17:38:06 +0000
Message-ID: <281807.rc1457783699@nixpkgs.nixlore.dev>
In-Reply-To: <281807.patch.5cfa0492b757@nixpkgs.nixlore.dev>
References: <281807@nixpkgs.nixlore.dev> <281807.patch.5cfa0492b757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281807#discussion_r1457783699
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -5,13 +5,13 @@ let
> [...]
> +  version = "0.69.0";
>  
>    src = fetchFromGitHub {
>      owner = "fsharp";
>      repo = "FsAutoComplete";
>      rev = "v${version}";
> -    sha256 = "sha256-wAPTJXD2CxZQA2EG4rQCM9v3dIu6hn3q23K7Vv9wkAk=";
> +    sha256 = "sha256-o0aR4yRzRb3y8vARuhP7JnBQ72XBX0whfpC51b2cqF0=";

```suggestion
    hash = "sha256-o0aR4yRzRb3y8vARuhP7JnBQ72XBX0whfpC51b2cqF0=";
```
