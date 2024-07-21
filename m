From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: 643 -> 661
Date: Sun, 21 Jul 2024 20:57:57 +0000
Message-ID: <328985.rc1685811018@nixpkgs.nixlore.dev>
In-Reply-To: <328985.patch.99a2487045d1@nixpkgs.nixlore.dev>
References: <328985@nixpkgs.nixlore.dev> <328985.patch.99a2487045d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328985#discussion_r1685811018
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -52,7 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://www.greenwoodsoftware.com/less/news.${finalAttrs.version}.html";
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "less";
> -    maintainers = with lib.maintainers; [ eelco dtzWill ];
> +    maintainers = with lib.maintainers; [
> +      eelco
> +      dtzWill

```suggestion
```

Inactive over a long time.
https://github.com/NixOS/nixpkgs/issues/290642
