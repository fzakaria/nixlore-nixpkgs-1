From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.corner: fix build
Date: Thu, 06 Feb 2025 21:48:00 +0000
Message-ID: <379861.rc1945521567@nixpkgs.nixlore.dev>
In-Reply-To: <379861.patch.6b31cde73764@nixpkgs.nixlore.dev>
References: <379861@nixpkgs.nixlore.dev> <379861.patch.6b31cde73764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379861#discussion_r1945521567
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/corner/default.nix b/pkgs/development/python-modules/corner/default.nix
> @@ -104,7 +102,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Make some beautiful corner plots";
>      homepage = "https://github.com/dfm/corner.py";
> -    changelog = "https://github.com/dfm/corner.py/releases/tag/${src.tag}";
> +    changelog = "https://github.com/dfm/corner.py/releases/tag/v${version}";

Why this?
