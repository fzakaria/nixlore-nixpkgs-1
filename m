From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 15:58:23 +0000
Message-ID: <307068.rc1661260772@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661260772
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -52,6 +54,28 @@ def get_dependencies(elf: ELFFile) -> List[str]:
>      return dependencies
>  
>  
> +def get_dlopen_dependencies(elf: ELFFile) -> List[str]:

For instance, this is how the code below wants to get typed in "modern Python":

```suggestion
def get_dlopen_dependencies(elf: ELFFile) -> list[str]:
```
