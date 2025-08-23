From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brisk: init at 2.3.0
Date: Sat, 23 Aug 2025 04:55:10 +0000
Message-ID: <367627.rc2295113276@nixpkgs.nixlore.dev>
In-Reply-To: <367627.patch.ecc4b5cfe9b9@nixpkgs.nixlore.dev>
References: <367627@nixpkgs.nixlore.dev> <367627.patch.ecc4b5cfe9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367627#discussion_r2295113276
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brisk/package.nix b/pkgs/by-name/br/brisk/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    description = "Ultra-fast, modern download manager for desktop";
> +    homepage = "https://github.com/BrisklyDev/brisk";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    mainProgram = "brisk";
> +  };

```suggestion
  platforms = lib.platforms.linux;
  };
```
buildFlutterApplication not support darwin
