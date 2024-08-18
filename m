From: "ilaumjd" <ilaumjd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Sun, 18 Aug 2024 00:33:43 +0000
Message-ID: <335100.rc1720864767@nixpkgs.nixlore.dev>
In-Reply-To: <335100.rc1720759232@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.rc1720759232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1720864767
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-parser/default.nix b/pkgs/development/python-modules/openstep-parser/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "kronenthaler";
> +    repo = "openstep-parser";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-xBxbSKiF6zVTwZGGjPADx1LkhQjX2VHZsct/xf3rkTs=";

Same error after i change the hash https://github.com/NixOS/nixpkgs/pull/335100/checks?check_run_id=28900872656
