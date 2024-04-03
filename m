From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Wed, 03 Apr 2024 05:05:30 +0000
Message-ID: <300570.rc1548917277@nixpkgs.nixlore.dev>
In-Reply-To: <300570.rc1545944551@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev> <300570.rc1545944551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1548917277
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stem/package.nix b/pkgs/by-name/st/stem/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchurl
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

from `nixpkgs` point of view, in current form stem can not be build

eg nixpkgs-review can't see any new packages added
