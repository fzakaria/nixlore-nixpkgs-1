From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haralyzer: init at 2.4.1
Date: Fri, 07 Feb 2025 23:57:43 +0000
Message-ID: <340315.rc1947335846@nixpkgs.nixlore.dev>
In-Reply-To: <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
References: <340315@nixpkgs.nixlore.dev> <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340315#discussion_r1947335846
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haralyzer/default.nix b/pkgs/development/python-modules/haralyzer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "haralyzer";
> +  version = "2.4.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "haralyzer";
> +    repo = "haralyzer";
> +    rev = "refs/tags/v${version}";

use tag
