From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wldash: init at 0.3.0
Date: Thu, 23 May 2024 07:37:53 +0000
Message-ID: <313098.rc1611160933@nixpkgs.nixlore.dev>
In-Reply-To: <313098.rc1610739433@nixpkgs.nixlore.dev>
References: <313098@nixpkgs.nixlore.dev> <313098.rc1610739433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313098#discussion_r1611160933
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wldash/package.nix b/pkgs/by-name/wl/wldash/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    homepage = "https://github.com/kennylevinsen/wldash";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ bbenno ];
> +    mainProgram = "wldash";
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"
> +    ];

Assume it works unless it doesn't, or couldn't (e.g. missing deps or upstream binary releases don't target this platform)
