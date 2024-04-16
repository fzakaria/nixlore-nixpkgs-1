From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-rules-cachyos: unstable-2024-04-10 -> unstable-2024-04-16
Date: Tue, 16 Apr 2024 17:26:46 +0000
Message-ID: <304469.rc1567719924@nixpkgs.nixlore.dev>
In-Reply-To: <304469.rc1567690917@nixpkgs.nixlore.dev>
References: <304469@nixpkgs.nixlore.dev> <304469.rc1567690917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304469#discussion_r1567719924
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ananicy-rules-cachyos/default.nix b/pkgs/misc/ananicy-rules-cachyos/default.nix
> @@ -1,30 +1,31 @@
> [...]
> +    rm $out/etc/ananicy.d/LICENSE
>      runHook postInstall
>    '';
>  
>    meta = with lib; {
>      homepage = "https://github.com/CachyOS/ananicy-rules";
> -    description = "ananicy-cpp-rules for CachyOS ";
> +    description = "CachyOS' ananicy-rules meant to be used with ananicy-cpp";

Afaik, there is no such guideline/hard rule. The new description looks a lot more clear, does it not?
