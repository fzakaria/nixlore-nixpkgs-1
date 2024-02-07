From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Wed, 07 Feb 2024 15:56:45 +0000
Message-ID: <266467.rc1481707585@nixpkgs.nixlore.dev>
In-Reply-To: <266467.rc1452765181@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.rc1452765181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1481707585
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +let orbax-checkpoint = buildPythonPackage rec {
> +  pname = "orbax-checkpoint";
> +  version = "0.4.8";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {

Let's open an issue upstream politely requesting that they tag releases. Most projects are supportive to using git tags, and it's usually an oversight when they don't.
