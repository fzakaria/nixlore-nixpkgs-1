From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: 0.68.0 -> 0.69.0
Date: Thu, 18 Jan 2024 10:47:09 +0000
Message-ID: <281385.rc1457262791@nixpkgs.nixlore.dev>
In-Reply-To: <281385.patch.1b221eef5516@nixpkgs.nixlore.dev>
References: <281385@nixpkgs.nixlore.dev> <281385.patch.1b221eef5516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281385#discussion_r1457262791
X-GitHub-Login: kirillrdy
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
