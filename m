From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manga-ocr: fix definition
Date: Mon, 03 Feb 2025 16:46:14 +0000
Message-ID: <379092.rc1939711445@nixpkgs.nixlore.dev>
In-Reply-To: <379092.rc1939702220@nixpkgs.nixlore.dev>
References: <379092@nixpkgs.nixlore.dev> <379092.rc1939702220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379092#discussion_r1939711445
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
> @@ -1,15 +1,25 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  python3Packages,

Maybe it would be good to have a fake `python3Packages = throw "no";` in the python alias list. Unless that would interfere with some obscure use case :thinking:
