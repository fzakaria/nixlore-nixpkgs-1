From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyflipper: init at unstable 2024-04-15
Date: Mon, 23 Sep 2024 05:06:33 +0000
Message-ID: <343729.rc1770775456@nixpkgs.nixlore.dev>
In-Reply-To: <343729.patch.7025e30f43c1@nixpkgs.nixlore.dev>
References: <343729@nixpkgs.nixlore.dev> <343729.patch.7025e30f43c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343729#discussion_r1770775456
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyflipper/default.nix b/pkgs/development/python-modules/pyflipper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchFromGitHub,
> +  pyserial,
> +  websocket-client
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyflipper";
> +  version = "unstable-2024-04-15";

```suggestion
  version = "0.18-unstable-2024-04-15";
```
https://github.com/wh00hw/pyFlipper/blob/e8a82a25eb766fac53a2e6e5fff6505f60cf0897/setup.py#L11
