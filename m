From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 09:48:41 +0000
Message-ID: <302272.rc1554886244@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554886244
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/midea-beautiful-air/default.nix b/pkgs/development/python-modules/midea-beautiful-air/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, pytest-socket
> +, requests-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "midea-beautiful-air";
> +  version = "0.10.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

And put `setuptools` into `build-system` instead.
