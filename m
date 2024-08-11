From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Sun, 11 Aug 2024 07:35:54 +0000
Message-ID: <318068.rc1712927524@nixpkgs.nixlore.dev>
In-Reply-To: <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1712927524
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      anas
> +      Scrumplex
> +    ];
> +    mainProgram = "lrcget";
> +    platforms = with lib.platforms; unix ++ windows;
> +    broken = stdenv.isDarwin; # needing some apple_sdk packages

```suggestion
```
