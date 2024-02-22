From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rojo: 7.4.0 -> 7.4.1
Date: Thu, 22 Feb 2024 09:40:24 +0000
Message-ID: <290531.rc1498951025@nixpkgs.nixlore.dev>
In-Reply-To: <290531.patch.a02aaf889004@nixpkgs.nixlore.dev>
References: <290531@nixpkgs.nixlore.dev> <290531.patch.a02aaf889004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290531#discussion_r1498951025
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
> @@ -12,17 +12,17 @@ let
> [...]
> +  version = "7.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "rojo-rbx";
>      repo = "rojo";
>      rev = "v${version}";
> -    sha256 = "sha256-Eh1G0jX9KXVlMZLl8whxULywadblWml232qvcq4JLJ4=";
> +    sha256 = "sha256-7fnzNYAbsZW/48C4dwpMXXQy2ZgxbYFSs85wNKGcu/4=";

```suggestion
    hash = "sha256-7fnzNYAbsZW/48C4dwpMXXQy2ZgxbYFSs85wNKGcu/4=";
```
