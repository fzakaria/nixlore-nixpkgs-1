From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 03 Mar 2024 18:11:40 +0000
Message-ID: <291897.rc1510343647@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1510294741@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1510294741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1510343647
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -1,49 +1,63 @@
> [...]
>      homepage = "https://flashprog.org";
>      description = "Utility for reading, writing, erasing and verifying flash ROM chips";
> -    license = with licenses; [ gpl2 gpl2Plus ];
> -    maintainers = with maintainers; [ felixsinger ];
> -    platforms = platforms.all;
> +    license = with lib.licenses; [ gpl2Plus ];
>      mainProgram = "flashprog";
> +    maintainers = with lib.maintainers; [ felixsinger funkeleinhorn ];

Okayy. Also looking forward to work with you in the future. I removed myself from the maintainers list for now. I would be open to have a chat.
