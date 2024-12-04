From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.apt-repo: init at 0-unstable-2023-09-27
Date: Wed, 04 Dec 2024 20:36:24 +0000
Message-ID: <332292.rc1870247605@nixpkgs.nixlore.dev>
In-Reply-To: <332292.rc1706935174@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev> <332292.rc1706935174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292#discussion_r1870247605
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pytestCheckHook,
> +  pythonOlder,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "apt-repo";
> +  version = "0-unstable-2023-09-27";

I applied the suggestion, ~~but the update script will likely revert it due to the lack of git tags.~~ (nevermind, that was incorrect)
