From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Sat, 14 Dec 2024 07:13:11 +0000
Message-ID: <350550.rc1884871330@nixpkgs.nixlore.dev>
In-Reply-To: <350550.rc1871299292@nixpkgs.nixlore.dev>
References: <350550@nixpkgs.nixlore.dev> <350550.rc1871299292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350550#discussion_r1884871330
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  setuptools,
> +  urllib3,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dirsearch";
> +  version = "0.4.3";
> +

addressed in #365128
