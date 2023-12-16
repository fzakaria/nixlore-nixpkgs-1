From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 13:35:25 +0000
Message-ID: <272380.rc1428811860@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428117719@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428117719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428811860
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -138,6 +84,6 @@ in stdenv.mkDerivation {
>      ];
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ expipiplus1 ma27 ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

We should check that before merging (I can do `aarch64-darwin` these days, but not much more than a smoke-test), but then I'd consider this thread to be solved.
