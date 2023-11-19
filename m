From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.analytics-python: init at 1.4.0
Date: Sun, 19 Nov 2023 10:32:43 +0000
Message-ID: <267949.rc1398373866@nixpkgs.nixlore.dev>
In-Reply-To: <267949.rc1396579086@nixpkgs.nixlore.dev>
References: <267949@nixpkgs.nixlore.dev> <267949.rc1396579086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267949#discussion_r1398373866
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, requests
> +, monotonic
> +, backoff
> +, python-dateutil
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "analytics-python";

Ok didn't know the package got renamed. I guess you wouldn't want the old one merged either way so I will check if this will work with nixified-ai.
