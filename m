From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 20 Mar 2024 13:37:04 +0000
Message-ID: <291897.rc1532095064@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1510293382@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1510293382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1532095064
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -1,49 +1,63 @@
> [...]
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://flashprog.org";
>      description = "Utility for reading, writing, erasing and verifying flash ROM chips";
> -    license = with licenses; [ gpl2 gpl2Plus ];
> -    maintainers = with maintainers; [ felixsinger ];
> -    platforms = platforms.all;
> +    license = with lib.licenses; [ gpl2Plus ];

Gpl2 is ambiguous and not recommended

https://www.gnu.org/licenses/identify-licenses-clearly.html
