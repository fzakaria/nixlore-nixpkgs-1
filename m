From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] envision: autopatchelf after build
Date: Mon, 18 Nov 2024 23:21:34 +0000
Message-ID: <337340.rc1847423363@nixpkgs.nixlore.dev>
In-Reply-To: <337340.rc1838685723@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev> <337340.rc1838685723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340#discussion_r1847423363
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -394,14 +413,21 @@ def main() -> None:
>          action="store_true",
>          help="Attempt to search for and relink libc dependencies.",
>      )
> +    parser.add_argument(
> +        "--no-add-existing",

Okay, so just --ignore-existing I guess.
