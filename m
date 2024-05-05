From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-ditaa: init at 1.0.2
Date: Sun, 05 May 2024 21:20:28 +0000
Message-ID: <309307.rc1590417290@nixpkgs.nixlore.dev>
In-Reply-To: <309307.patch.2df67b65a050@nixpkgs.nixlore.dev>
References: <309307@nixpkgs.nixlore.dev> <309307.patch.2df67b65a050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309307#discussion_r1590417290
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonNamespaces = [ "sphinxcontrib" ];
> +
> +  meta = with lib; {
> +    description = "Sphinx ditaa extension";
> +    homepage = "https://pypi.org/project/sphinxcontrib-ditaa";
> +    maintainers = with maintainers; [ ];
> +    license = licenses.bsd0;

```suggestion
  meta = {
    description = "Sphinx ditaa extension";
    homepage = "https://pypi.org/project/sphinxcontrib-ditaa";
    maintainers = with lib.maintainers; [ ];
    license = lib.licenses.bsd0;
```

If you would like to be maintainer for this package please add your self like this:

```nix
maintainers = with lib.maintainers; [ rconybea ];
```
