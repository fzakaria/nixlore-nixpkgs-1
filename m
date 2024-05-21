From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Tue, 21 May 2024 15:43:03 +0000
Message-ID: <313408.rc1608552778@nixpkgs.nixlore.dev>
In-Reply-To: <313408.patch.0ed1644d7bce@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.patch.0ed1644d7bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1608552778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix b/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix
> @@ -0,0 +1,44 @@
> +/* Collect Python interpreters from attrset `pkgs.pythonInterpreters`.
> +
> +The return type is an attrset with the following shape:
> +```
> +{
> +  ${interpreterFieldValue} = {
> +    interpreter = ${interpreterFieldValue};
> +    pkgKey = ${pkgKey};

I have never seen to the attr of a package being referred to as pkgKey. We should probably use attrPath or so instead.
