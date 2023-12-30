From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winhelpcgi: remove override libpng
Date: Sat, 30 Dec 2023 17:58:42 +0000
Message-ID: <270123.rc1438670763@nixpkgs.nixlore.dev>
In-Reply-To: <270123.patch.cbe6928cc50b@nixpkgs.nixlore.dev>
References: <270123@nixpkgs.nixlore.dev> <270123.patch.cbe6928cc50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270123#discussion_r1438670763
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/winhelpcgi/default.nix b/pkgs/development/tools/winhelpcgi/default.nix
> @@ -9,15 +10,14 @@
> [...]
> -
>      homepage = "http://www.herdsoft.com/linux/produkte/winhelpcgi.html";
> -
>      license = lib.licenses.gpl2Only;
> -
>      maintainers = [ lib.maintainers.shlevy ];
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.isAarch64;

isDarwin too?
