From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 03 Mar 2024 14:59:22 +0000
Message-ID: <291897.rc1510293507@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1510293507
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -1,49 +1,63 @@
> [...]
>      description = "Utility for reading, writing, erasing and verifying flash ROM chips";
> -    license = with licenses; [ gpl2 gpl2Plus ];
> -    maintainers = with maintainers; [ felixsinger ];
> -    platforms = platforms.all;
> +    license = with lib.licenses; [ gpl2Plus ];
>      mainProgram = "flashprog";
> +    maintainers = with lib.maintainers; [ felixsinger funkeleinhorn ];
> +    platforms = lib.platforms.all;

Why did you move this line?
