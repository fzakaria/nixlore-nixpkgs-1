From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Sun, 21 Jul 2024 20:16:55 +0000
Message-ID: <310201.rc1685805570@nixpkgs.nixlore.dev>
In-Reply-To: <310201.rc1643119740@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.rc1643119740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1685805570
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,84 @@
> [...]
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
>      license = licenses.asl20;
>      mainProgram = "zap";
>    };
> -}
> +
> +  passthru = { inherit sources; };

removed
