From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.helium: init at 5.1.1
Date: Fri, 21 Feb 2025 21:57:44 +0000
Message-ID: <382605.rc1966253447@nixpkgs.nixlore.dev>
In-Reply-To: <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
References: <382605@nixpkgs.nixlore.dev> <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382605#discussion_r1966253447
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "helium";
> +  version = "5.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mherrmann";
> +    repo = "helium";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
