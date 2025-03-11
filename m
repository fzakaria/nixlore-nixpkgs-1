From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 11 Mar 2025 15:41:52 +0000
Message-ID: <360310.rc1989590037@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1989590037
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -87,7 +95,7 @@ buildPythonPackage rec {
>      sortedcontainers
>      sqlalchemy
>      sympy
> -    unicorn
> +    unicorn'

It looks like we should now have the ability to depend on `unicorn-angr` (even if just temporarily):
https://github.com/NixOS/nixpkgs/pull/388155
