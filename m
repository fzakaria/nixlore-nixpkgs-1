From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprocs: 0.7.0 -> 0.7.1
Date: Sat, 29 Jun 2024 17:59:54 +0000
Message-ID: <323408.rc1659921465@nixpkgs.nixlore.dev>
In-Reply-To: <323408.patch.55211c178c7a@nixpkgs.nixlore.dev>
References: <323408@nixpkgs.nixlore.dev> <323408.patch.55211c178c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323408#discussion_r1659921465
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mprocs/default.nix b/pkgs/tools/misc/mprocs/default.nix
> @@ -1,24 +1,30 @@
> [...]
> +  version = "0.7.1";
>  
>    src = fetchFromGitHub {
>      owner = "pvolok";
>      repo = "mprocs";
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-e15SzlX8CHzWOF4UnPybqYHELuT2vZ+4mkbz413WDr4=";
> +    sha256 = "sha256-gK2kgc0Y0s1xys+pUadi8BhGeYxtyKRhNycCoqftmDI=";

For next time:

```suggestion
    hash = "sha256-gK2kgc0Y0s1xys+pUadi8BhGeYxtyKRhNycCoqftmDI=";
```
