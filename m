From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Wed, 12 Feb 2025 09:48:05 +0000
Message-ID: <381255.rc1952314852@nixpkgs.nixlore.dev>
In-Reply-To: <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev> <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#discussion_r1952314852
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flipperzero-toolchain/package.nix b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Toolchain for the flipperzero";
> +    homepage = "https://github.com/flipperdevices/flipperzero-toolchain";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ CodeRadu ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Toolchain for the flipperzero";
    homepage = "https://github.com/flipperdevices/flipperzero-toolchain";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ CodeRadu ];
    platforms = lib.platforms.linux;
  };
```
