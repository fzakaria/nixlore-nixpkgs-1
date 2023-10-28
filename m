From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 04:53:27 +0000
Message-ID: <263242.rc1375166488@nixpkgs.nixlore.dev>
In-Reply-To: <263242.r1702698796@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.r1702698796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375166488
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pydbus
> +, pygobject3
> +, unidecode
> +, setuptools
> +,
> +}:
> +buildPythonPackage rec {
> +  pname = "mpris_server";

```suggestion
  pname = "mpris-server";
```
Please use a hyphen instead.
See more details https://github.com/NixOS/nixpkgs/issues/245383.
