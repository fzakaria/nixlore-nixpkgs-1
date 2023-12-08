From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Fri, 08 Dec 2023 09:14:20 +0000
Message-ID: <261266.rc1420153392@nixpkgs.nixlore.dev>
In-Reply-To: <261266.patch.548841426b8f@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev> <261266.patch.548841426b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1420153392
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/hetzner/default.nix b/pkgs/tools/networking/octodns/providers/hetzner/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, setuptools
> +, wheel
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "octodns-hetzner";
> +  # the latest release tag is over a year behind.
> +  version = "unstable-2023-09-29";

```suggestion
  version = "0.0.2-unstable-2023-09-29";
```
It may be helpful to add the latest released version to see what version it is based on.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
