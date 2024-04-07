From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 09:49:24 +0000
Message-ID: <302272.rc1554886359@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554886359
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/midea-beautiful-air/default.nix b/pkgs/development/python-modules/midea-beautiful-air/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  disabledTestPaths = [
> +    # tests optional dependencies + network
> +    "tests/test_cli.py"
> +  ];
> +
> +  pythonImportsCheck = [ "midea_beautiful" ];
> +
> +  meta = with lib; {

changelog https://github.com/nbogojevic/midea-beautiful-air/releases
