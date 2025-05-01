From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 01 May 2025 22:12:16 +0000
Message-ID: <402019.rc2070874239@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.59dadfa4fc6e@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.59dadfa4fc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2070874239
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backward-cpp/package.nix b/pkgs/by-name/ba/backward-cpp/package.nix
> @@ -2,33 +2,29 @@
> [...]
>      description = "Beautiful stack trace pretty printer for C++";
>      homepage = "https://github.com/bombela/backward-cpp";
> -    license = licenses.mit;
> -    platforms = platforms.all;
> -    maintainers = [ ];
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ ];

Would you consider adding yourself as a maintainer?
