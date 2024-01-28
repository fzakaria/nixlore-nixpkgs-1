From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 28 Jan 2024 11:00:28 +0000
Message-ID: <284010.rc1468820756@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1468819899@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1468819899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1468820756
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  meta = with lib; {
> +    description = "A high-performance, multiplayer code editor from the creators of Atom and Tree-sitter";
> +    homepage = "https://zed.dev";
> +    changelog = "https://github.com/zed-industries/zed/releases/tag/v${version}";
> +    license = with licenses; [ asl20 agpl3Only gpl3Only ];

Furthermore, the license of the Zed **editor** is just GPL 3.0. Only GPUI is Apache licensed, and only the serverside services (which are not bundled in this package) are AGPL 3.0 licensed.
