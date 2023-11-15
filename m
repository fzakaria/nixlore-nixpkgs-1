From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.textual-dev: init at 1.2.1
Date: Wed, 15 Nov 2023 22:19:40 +0000
Message-ID: <267542.rc1394899057@nixpkgs.nixlore.dev>
In-Reply-To: <267542.rc1393663000@nixpkgs.nixlore.dev>
References: <267542@nixpkgs.nixlore.dev> <267542.rc1393663000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267542#discussion_r1394899057
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "1.2.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Textualize";
> +    repo = pname;

A lot of packages write it with pname, but it is actually not considered the same and hence my suggestion. (Based on multiple reviews that I've received)
