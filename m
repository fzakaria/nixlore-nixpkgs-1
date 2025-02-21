From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.atproto: init at 0.0.59
Date: Fri, 21 Feb 2025 19:56:07 +0000
Message-ID: <383978.rc1966098158@nixpkgs.nixlore.dev>
In-Reply-To: <383978.patch.5b70ebc53679@nixpkgs.nixlore.dev>
References: <383978@nixpkgs.nixlore.dev> <383978.patch.5b70ebc53679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383978#discussion_r1966098158
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  version = "3.0.1";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-KXB1LecOX9ysRkaQDN76oNygjbm11ZxAtUltmeO/+mQ=";
> +  };

fetchFromGitHub is preferred now
