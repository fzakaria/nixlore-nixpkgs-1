From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Mon, 18 Mar 2024 01:42:54 +0000
Message-ID: <294988.rc1527678684@nixpkgs.nixlore.dev>
In-Reply-To: <294988.rc1525242111@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.rc1525242111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1527678684
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -344,6 +344,16 @@ applied to the reference:
>  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
>  ```
>  
> +Since the advent of `pkgs/by-name` hierarchy, there is an extra alternative:
> +instead of writing the code above in `all-packages.nix`, the corresponding code

1. Unfortunately the override can be a bit complicated, since the "library" is accessed behind `python3Packages`. But it happens in both scenarios, so nothing was lost.
2. I am sprint-removing the ones in top-level.

That being said, I believe I will need to rewrite this whole text, showing the new vs the legacy method or something similar.
