From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsraft: 0.30 -> 0.31; newsraft: refactor
Date: Sun, 08 Jun 2025 16:23:17 +0000
Message-ID: <415045.rc2134759801@nixpkgs.nixlore.dev>
In-Reply-To: <415045.patch.42aa57c539c5@nixpkgs.nixlore.dev>
References: <415045@nixpkgs.nixlore.dev> <415045.patch.42aa57c539c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415045#discussion_r2134759801
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
> @@ -6,49 +6,46 @@
> [...]
>      license = lib.licenses.isc;
>      maintainers = with lib.maintainers; [
>        arthsmn
>        luftmensch-luftmensch
>      ];
>      mainProgram = "newsraft";
>      platforms = lib.platforms.all;
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin; # https://codeberg.org/newsraft/newsraft/issues/205
```
