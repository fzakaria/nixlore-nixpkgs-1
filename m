From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Sun, 09 Feb 2025 14:49:33 +0000
Message-ID: <357554.rc1948124610@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r1948124610
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mawk/default.nix b/pkgs/development/python-modules/mawk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-ThFbL36ul0Br8jYLr7oi7+4D0p/ymENqadtQaxU10vE=";
> +  };
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = [
> +    python3Packages.poetry-core

```suggestion
    poetry-core
```
