From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2r,pythonPackages311.{flupy,vecs}: init at 0.2.51
Date: Fri, 12 Jul 2024 15:04:32 +0000
Message-ID: <326237.rc1676074644@nixpkgs.nixlore.dev>
In-Reply-To: <326237.patch.d329c17e7e4b@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev> <326237.patch.d329c17e7e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237#discussion_r1676074644
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vecs/default.nix b/pkgs/development/python-modules/vecs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "vecs";
> +  version = "0.4.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-CmApQUOuxDvQNEu5I1tuV/j5GdECU49rmJ17hQlaMc4=";

```suggestion
    hash = "sha256-CmApQUOuxDvQNEu5I1tuV/j5GdECU49rmJ17hQlaMc4=";
```
