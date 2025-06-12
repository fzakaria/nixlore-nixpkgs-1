From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ice: init at 2025.04.06
Date: Thu, 12 Jun 2025 08:41:26 +0000
Message-ID: <415799.rc2142075251@nixpkgs.nixlore.dev>
In-Reply-To: <415799.rc2140494721@nixpkgs.nixlore.dev>
References: <415799@nixpkgs.nixlore.dev> <415799.rc2140494721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415799#discussion_r2142075251
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    homepage = "https://github.com/iDvel/rime-ice";
> +    changelog = "https://github.com/iDvel/rime-ice/blob/main/others/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      xddxdd
> +      moraxyc
> +      luochen1990
> +    ];

Yes, I'm willing to help maintain it! 👍 @Moraxyc Can you add me as a maintainer?
