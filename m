From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wldash: init at 0.3.0
Date: Wed, 22 May 2024 22:24:12 +0000
Message-ID: <313098.rc1610739433@nixpkgs.nixlore.dev>
In-Reply-To: <313098.patch.52de80df9a96@nixpkgs.nixlore.dev>
References: <313098@nixpkgs.nixlore.dev> <313098.patch.52de80df9a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313098#discussion_r1610739433
X-GitHub-Login: nicoonoclaste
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

Shouldn't it be `lib.platforrms.linux`, unless this is x86-specific?
