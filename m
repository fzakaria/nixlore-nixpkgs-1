From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ki: init at 0-unstable-2023-11-08
Date: Thu, 25 Apr 2024 22:23:51 +0000
Message-ID: <301701.rc1580201181@nixpkgs.nixlore.dev>
In-Reply-To: <301701.rc1580057751@nixpkgs.nixlore.dev>
References: <301701@nixpkgs.nixlore.dev> <301701.rc1580057751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301701#discussion_r1580201181
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ki/default.nix b/pkgs/development/python-modules/ki/default.nix
> @@ -0,0 +1,75 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pythonOlder
> +, anki
> +, cmake
> +, python3

@SuperSandro2000 is there any one place these sorts of things are documented? im trying to make a checklist of things to look for during reviews and didn't know this one
