From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wldash: init at 0.3.0
Date: Thu, 23 May 2024 05:07:39 +0000
Message-ID: <313098.rc1610983408@nixpkgs.nixlore.dev>
In-Reply-To: <313098.rc1610739433@nixpkgs.nixlore.dev>
References: <313098@nixpkgs.nixlore.dev> <313098.rc1610739433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313098#discussion_r1610983408
X-GitHub-Login: bbenno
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

Yeah, I thought of this as well. AFAIK, nothing specific to x86. However, I am uncertain about whether it builds and runs on other Linux platforms, such as ARM and PPC. Additionally, I question whether it is reasonable to proceed with this uncertainty and risk, including those platforms. Any suggestion?
