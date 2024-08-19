From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/qtile: test extraPackages and qtile-extras
Date: Mon, 19 Aug 2024 23:16:29 +0000
Message-ID: <316208.rc1722498265@nixpkgs.nixlore.dev>
In-Reply-To: <316208.patch.78b1309ad436@nixpkgs.nixlore.dev>
References: <316208@nixpkgs.nixlore.dev> <316208.patch.78b1309ad436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316208#discussion_r1722498265
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    config = { stdenvNoCC, fetchurl }:
> +      stdenvNoCC.mkDerivation {
> +        name = "qtile-config";
> +        version = "0.0.1";
> +
> +        src = fetchurl {
> +          url = "https://raw.githubusercontent.com/qtile/qtile/master/libqtile/resources/default_config.py";

```suggestion
          url = "https://raw.githubusercontent.com/qtile/qtile/SOME_REVISION/libqtile/resources/default_config.py";
```
