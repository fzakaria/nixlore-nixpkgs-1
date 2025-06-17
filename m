From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: 2.32.3 -> 2.32.4
Date: Tue, 17 Jun 2025 16:28:05 +0000
Message-ID: <416500.rc2152695828@nixpkgs.nixlore.dev>
In-Reply-To: <416500.rc2147685427@nixpkgs.nixlore.dev>
References: <416500@nixpkgs.nixlore.dev> <416500.rc2147685427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416500#discussion_r2152695828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -1,11 +1,12 @@
>  {
>    lib,
>    stdenv,
> +  setuptools,

Meaning this would go above urllib3.
