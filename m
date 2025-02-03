From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manga-ocr: fix definition
Date: Mon, 03 Feb 2025 23:02:16 +0000
Message-ID: <379092.rc1940244487@nixpkgs.nixlore.dev>
In-Reply-To: <379092.rc1939702220@nixpkgs.nixlore.dev>
References: <379092@nixpkgs.nixlore.dev> <379092.rc1939702220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379092#discussion_r1940244487
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
> @@ -1,15 +1,25 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  python3Packages,

shit my bad, iirc I took inspiration from some other derivations, though most probably not from the `pkgs/development/python-modules/` directory
