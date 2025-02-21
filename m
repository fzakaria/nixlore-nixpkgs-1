From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.atproto: init at 0.0.59
Date: Fri, 21 Feb 2025 19:55:20 +0000
Message-ID: <383978.rc1966097410@nixpkgs.nixlore.dev>
In-Reply-To: <383978.patch.5b70ebc53679@nixpkgs.nixlore.dev>
References: <383978@nixpkgs.nixlore.dev> <383978.patch.5b70ebc53679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383978#discussion_r1966097410
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atproto/default.nix b/pkgs/development/python-modules/atproto/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  format = "pyproject";
> +  disabled = pythonOlder "3.8";
> +
> +  # use GitHub, pypi does not include tests
> +  src = fetchFromGitHub {
> +    owner = "MarshalX";
> +    repo = "atproto";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
