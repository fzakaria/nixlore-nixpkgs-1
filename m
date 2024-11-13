From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Wed, 13 Nov 2024 15:45:33 +0000
Message-ID: <354823.rc1840646285@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1840646285
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "arxiv";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lukasschwab";
> +    repo = "arxiv.py";
> +    rev = version;

`refs/tags/${version}` is safer should there be a branch with the same name as the tag
