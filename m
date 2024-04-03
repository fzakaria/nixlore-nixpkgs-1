From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Wed, 03 Apr 2024 19:07:20 +0000
Message-ID: <300570.rc1550307636@nixpkgs.nixlore.dev>
In-Reply-To: <300570.rc1550296133@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev> <300570.rc1550296133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1550307636
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stem/default.nix b/pkgs/development/tools/stem/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchurl
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

`python3.pkgs` just aliases to `python3packages`, so it should be exactly the same. I'm not sure if there's a style guide though.
