From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: 1.12.2 -> 1.13.0
Date: Fri, 12 Jan 2024 15:55:24 +0000
Message-ID: <280234.rc1450636607@nixpkgs.nixlore.dev>
In-Reply-To: <280234.patch.577cf0f895fb@nixpkgs.nixlore.dev>
References: <280234@nixpkgs.nixlore.dev> <280234.patch.577cf0f895fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280234#discussion_r1450636607
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -103,16 +101,16 @@ stdenv.mkDerivation
> [...]
>  
>    nativeBuildInputs = [
>      cmake
>      git
>      pkg-config
>      slang
> -    wrapQtAppsHook
> +    qt6.wrapQtAppsHook

```suggestion
    wrapQtAppsHook
```
