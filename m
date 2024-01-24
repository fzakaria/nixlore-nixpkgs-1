From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] khal: override urwid
Date: Wed, 24 Jan 2024 22:47:26 +0000
Message-ID: <283495.rc1465634284@nixpkgs.nixlore.dev>
In-Reply-To: <283495.patch.001dfac4c865@nixpkgs.nixlore.dev>
References: <283495@nixpkgs.nixlore.dev> <283495.patch.001dfac4c865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283495#discussion_r1465634284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
> @@ -6,27 +6,49 @@
> [...]
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-yI33pB/t+UISvSbLUzmsZqBxLF6r8R3j9iPNeosKcYw=";
>    };
>  
>    nativeBuildInputs = [
>      glibcLocales
>      installShellFiles
>    ] ++ (with python3.pkgs; [

```suggestion
] ++ (with py.pkgs; [
```
