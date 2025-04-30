From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.python-coinmarketcap: init at 0.6
Date: Wed, 30 Apr 2025 16:23:35 +0000
Message-ID: <398465.rc2069045024@nixpkgs.nixlore.dev>
In-Reply-To: <398465.patch.564c1c2b218f@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev> <398465.patch.564c1c2b218f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465#discussion_r2069045024
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "python-coinmarketcap";
> +  version = "0.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "rsz44";
> +    repo = "python-coinmarketcap";
> +    rev = "de069d55d7cc5eea9cd194b47d4609c4846d59d1";

```suggestion
    rev = "de069d55d7cc5eea9cd194b47d4609c4846d59d1"; # no tags
```
