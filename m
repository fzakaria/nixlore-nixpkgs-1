From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manga-ocr: fix definition
Date: Mon, 03 Feb 2025 16:40:06 +0000
Message-ID: <379092.rc1939702220@nixpkgs.nixlore.dev>
In-Reply-To: <379092.patch.706812ad06f7@nixpkgs.nixlore.dev>
References: <379092@nixpkgs.nixlore.dev> <379092.patch.706812ad06f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379092#discussion_r1939702220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
> @@ -1,15 +1,25 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  python3Packages,

That should not have been merged in the first place 😅
