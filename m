From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 00:59:23 +0000
Message-ID: <325279.rc1667826418@nixpkgs.nixlore.dev>
In-Reply-To: <325279.patch.8e0ac093067e@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev> <325279.patch.8e0ac093067e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#discussion_r1667826418
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ploomber-extension/default.nix b/pkgs/development/python-modules/ploomber-extension/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # using pypi archive which includes pre-built assets
> +  src = fetchPypi {
> +    pname = "ploomber_extension";
> +    inherit version;
> +    hash = "sha256-wsldqLhJfOESH9aMMzz1Y/FXofHyfgrl81O95NePXSA=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
