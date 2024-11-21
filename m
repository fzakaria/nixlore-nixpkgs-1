From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.opensearch-py: fix build
Date: Thu, 21 Nov 2024 15:57:10 +0000
Message-ID: <357642.rc1852407363@nixpkgs.nixlore.dev>
In-Reply-To: <357642.patch.01dbbb39ec48@nixpkgs.nixlore.dev>
References: <357642@nixpkgs.nixlore.dev> <357642.patch.01dbbb39ec48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357642#discussion_r1852407363
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygelf/default.nix b/pkgs/development/python-modules/pygelf/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  mock,
> +  pytestCheckHook,
> +  requests,
> +  cacert,
> +}:
> +buildPythonPackage rec {
> +  pname = "pygelf";
> +  version = "0.4.2";

```suggestion
  version = "0.4.2";
  pyproject = true;
```
