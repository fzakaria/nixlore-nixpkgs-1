From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.gardena-bluetooth: init at 1.4.1
Date: Thu, 11 Jan 2024 20:09:56 +0000
Message-ID: <275476.rc1449344127@nixpkgs.nixlore.dev>
In-Reply-To: <275476.rc1438684499@nixpkgs.nixlore.dev>
References: <275476@nixpkgs.nixlore.dev> <275476.rc1438684499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275476#discussion_r1449344127
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gardena-bluetooth/default.nix b/pkgs/development/python-modules/gardena-bluetooth/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gardena-bluetooth";
> +  version = "1.4.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";

Thanks, updated.
