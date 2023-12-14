From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayim: init at 1.1.0
Date: Thu, 14 Dec 2023 14:32:27 +0000
Message-ID: <274138.rc1426797775@nixpkgs.nixlore.dev>
In-Reply-To: <274138.patch.245ec77ccf1b@nixpkgs.nixlore.dev>
References: <274138@nixpkgs.nixlore.dev> <274138.patch.245ec77ccf1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274138#discussion_r1426797775
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mayim";
> +  version = "1.1.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "ahopkins";
> +    repo = pname;

nits: Since `repo` and `pname` are semantically different, `repo = "mayim"` is preferred rather than `repo = pname`.
