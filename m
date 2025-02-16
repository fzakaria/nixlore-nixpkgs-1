From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warcio: fix build
Date: Sun, 16 Feb 2025 23:58:46 +0000
Message-ID: <382418.rc1957448775@nixpkgs.nixlore.dev>
In-Reply-To: <382418.patch.e8234072b5a4@nixpkgs.nixlore.dev>
References: <382418@nixpkgs.nixlore.dev> <382418.patch.e8234072b5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382418#discussion_r1957448775
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warcio/default.nix b/pkgs/development/python-modules/warcio/default.nix
> @@ -47,13 +48,12 @@ buildPythonPackage rec {
>      pytestCheckHook
>      requests
>      wsgiprox
> +    pytest-cov

please try pytest-cov-stub
