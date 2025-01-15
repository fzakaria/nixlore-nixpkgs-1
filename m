From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-panel: unstable-2023-11-13 -> 1.0.0-alpha.5.1
Date: Wed, 15 Jan 2025 15:11:16 +0000
Message-ID: <374061.rc1916829264@nixpkgs.nixlore.dev>
In-Reply-To: <374061.patch.c09f7b4ef177@nixpkgs.nixlore.dev>
References: <374061@nixpkgs.nixlore.dev> <374061.patch.c09f7b4ef177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374061#discussion_r1916829264
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
> @@ -13,17 +13,17 @@
> [...]
> +  version = "1.0.0-alpha.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = "cosmic-panel";
> -    rev = "f07cccbd2dc15ede5aeb7646c61c6f62cb32db0c";
> -    hash = "sha256-uUq+xElZMcG5SWzha9/8COaenycII5aiXmm7sXGgjXE=";
> +    rev = "epoch-1.0.0-alpha.5.1";

```suggestion
    tag = "epoch-${version}";
```
