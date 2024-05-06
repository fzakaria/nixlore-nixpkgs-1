From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Mon, 06 May 2024 06:15:03 +0000
Message-ID: <309426.rc1590579007@nixpkgs.nixlore.dev>
In-Reply-To: <309426.patch.197d6261ebf8@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.patch.197d6261ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1590579007
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonNamespaces = [ "sphinxcontrib" ];
> +
> +  meta = {
> +    description = "Sphinx ditaa extension";
> +    homepage = "https://pypi.org/project/sphinxcontrib-ditaa";
> +    maintainers = with lib.maintainers; [ rconybea ];
> +    license = lib.licenses.bsd0;

```suggestion
    license = lib.licenses.bsd2;
```
Please do not provide the wrong license.
PyPI says BSD and the source code includes the 2-clause BSD license file.
https://pypi.org/project/sphinxcontrib-ditaa/
