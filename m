From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sword: 1.8.1 -> 1.9.0
Date: Fri, 17 May 2024 02:01:17 +0000
Message-ID: <312310.rc1604251019@nixpkgs.nixlore.dev>
In-Reply-To: <312310.patch.f4dc8f8e7994@nixpkgs.nixlore.dev>
References: <312310@nixpkgs.nixlore.dev> <312310.patch.f4dc8f8e7994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312310#discussion_r1604251019
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -36,9 +57,8 @@ stdenv.mkDerivation rec {
>        translators of the Bible, and have a growing collection of many hundred
>        texts in around 100 languages.
>      '';
> -    license = licenses.gpl2;
> -    maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
