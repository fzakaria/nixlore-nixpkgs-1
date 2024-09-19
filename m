From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backrest: init at 1.5.0
Date: Thu, 19 Sep 2024 11:55:02 +0000
Message-ID: <342141.rc1766698103@nixpkgs.nixlore.dev>
In-Reply-To: <342141.patch.76fbeedfa5f4@nixpkgs.nixlore.dev>
References: <342141@nixpkgs.nixlore.dev> <342141.patch.76fbeedfa5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342141#discussion_r1766698103
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ interdependence ];
> +    mainProgram = "backrest";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"

```suggestion
    platforms = lib.platforms.unix;
```
