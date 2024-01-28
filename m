From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnlpy: init at 0.1.5
Date: Sun, 28 Jan 2024 10:13:34 +0000
Message-ID: <281134.rc1468811848@nixpkgs.nixlore.dev>
In-Reply-To: <281134.rc1468539562@nixpkgs.nixlore.dev>
References: <281134@nixpkgs.nixlore.dev> <281134.rc1468539562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281134#discussion_r1468811848
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgnlpy/default.nix b/pkgs/development/python-modules/wgnlpy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, cryptography
> +, pyroute2
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "wgnlpy";
> +  version = "0.1.5";
> +  format = "pyproject";

I've updated and tested it. Thanks for the hint!
