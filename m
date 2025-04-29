From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 06:32:28 +0000
Message-ID: <388735.rc2065592630@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2063142521@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2063142521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065592630
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  version = "2025.3.19";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "unsloth";
> +    inherit version;
> +    hash = "sha256-dBOkF5RrFMNtKjMc3eRZOIvn2zfhXnNLeot5S0Rrse8=";
> +  };

The GitHub tags don't match the tags on PyPI, they are more fine grained on PyPI.

See https://github.com/unslothai/unsloth/tags `2025-03`, `2025-02-v2`, `2025-02`, `2025-01`, ...
https://pypi.org/project/unsloth/#history `2025.4.1`, `2025.3.19`, `2025.3.18`, ...
