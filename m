From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Sun, 30 Jun 2024 13:15:53 +0000
Message-ID: <313539.rc1660179015@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1660178541@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1660178541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1660179015
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -385,16 +403,15 @@ rec {
> [...]
>    };
>  
>    apple-m1 = {
> -    gcc = {
> -      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
> -      cpu = "apple-a13";
> -    };
> +    cpuModel = "apple_m1";

Likely, needs testing though.
