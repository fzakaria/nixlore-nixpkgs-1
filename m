From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ch9344: 2.0 -> 0-unstable-2024-11-15
Date: Mon, 25 Nov 2024 15:38:25 +0000
Message-ID: <354536.rc1856834234@nixpkgs.nixlore.dev>
In-Reply-To: <354536.rc1853966414@nixpkgs.nixlore.dev>
References: <354536@nixpkgs.nixlore.dev> <354536.rc1853966414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354536#discussion_r1856834234
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -2,16 +2,15 @@
> [...]
>    src = fetchzip {
>      name = "CH9344SER_LINUX.zip";
>      url = "https://www.wch.cn/downloads/file/386.html#CH9344SER_LINUX.zip";
> -    hash = "sha256-YKNMYpap7CjhgTIpd/M9+nB11NtpwGYT/P14J6q3XZg=";
> +    hash = "sha256-ZZ/8s26o7wRwHy6c0m1vZ/DtRW5od+NgiU6aXZBVfc4=";
>    };
>  
>    patches = [

Kept it because I knew their code would be broken soon or later, so I want to keep the change set minimal. Currently used again to provide Linux 6.12 patch.
