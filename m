From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ch9344: 2.0 -> 0-unstable-2024-11-15
Date: Thu, 28 Nov 2024 13:09:52 +0000
Message-ID: <354536.rc1862172105@nixpkgs.nixlore.dev>
In-Reply-To: <354536.rc1853966414@nixpkgs.nixlore.dev>
References: <354536@nixpkgs.nixlore.dev> <354536.rc1853966414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354536#discussion_r1862172105
X-GitHub-Login: blitz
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

Looking at the upstream code I can confirm that this will need fixing eventually. :)
