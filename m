From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: init at 0.1.0
Date: Thu, 12 Jun 2025 10:17:44 +0000
Message-ID: <415888.rc2142279954@nixpkgs.nixlore.dev>
In-Reply-To: <415888.rc2142123676@nixpkgs.nixlore.dev>
References: <415888@nixpkgs.nixlore.dev> <415888.rc2142123676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415888#discussion_r2142279954
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    license = lib.licenses.asl20;
> +    mainProgram = "container";
> +    maintainers = with lib.maintainers; [
> +      xiaoxiangmoe
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +    ];

I also prefer this package could be built from source. Let us use prebuilt binary first. And I'll change it to built from source in next PR.
