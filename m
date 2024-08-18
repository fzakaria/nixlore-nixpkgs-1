From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.notobuilder: init at 0-unstable-2024-08-03
Date: Sun, 18 Aug 2024 09:08:08 +0000
Message-ID: <333709.rc1720930456@nixpkgs.nixlore.dev>
In-Reply-To: <333709.patch.bcd82a2c121f@nixpkgs.nixlore.dev>
References: <333709@nixpkgs.nixlore.dev> <333709.patch.bcd82a2c121f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333709#discussion_r1720930456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufomerge/default.nix b/pkgs/development/python-modules/ufomerge/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    fontfeatures
> +  ];
> +
> +  disabledTestPaths = [
> +    # Failing due to fonttools bein to old

*being
