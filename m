From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.replicate: init at 0.34.1
Date: Tue, 01 Oct 2024 14:46:11 +0000
Message-ID: <345710.rc1783001553@nixpkgs.nixlore.dev>
In-Reply-To: <345710.patch.47142b84f97e@nixpkgs.nixlore.dev>
References: <345710@nixpkgs.nixlore.dev> <345710.patch.47142b84f97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345710#discussion_r1783001553
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/replicate/default.nix b/pkgs/development/python-modules/replicate/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pytest-recording,
> +  respx,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "replicate";
> +  version = "0.34.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
