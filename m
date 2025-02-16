From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.metaflow: init at 2.13.7
Date: Sun, 16 Feb 2025 21:49:27 +0000
Message-ID: <366237.rc1957422301@nixpkgs.nixlore.dev>
In-Reply-To: <366237.patch.d9759cfd78a0@nixpkgs.nixlore.dev>
References: <366237@nixpkgs.nixlore.dev> <366237.patch.d9759cfd78a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366237#discussion_r1957422301
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "2.13.7";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "Netflix";
> +    repo = "metaflow";
> +    rev = "refs/tags/${version}";

use `tag = "${version}"`
