From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Mon, 01 Apr 2024 04:10:42 +0000
Message-ID: <300570.rc1545944551@nixpkgs.nixlore.dev>
In-Reply-To: <300570@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1545944551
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

python libraries should not be added to `by-name`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#limitations
