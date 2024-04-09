From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 09 Apr 2024 15:39:33 +0000
Message-ID: <301350.rc1557876421@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1551025760@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1551025760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1557876421
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  `substituteAll` but have fewer pitfalls.
> +
> +  Attribute arguments:
> +
> +  - `srcOrAttrs`: either the path to the file to substitute, or an attrset that fits into `substitute`
> +
> +  - `attrs`: each entry in this set corresponds to a `--subst-var-by` entry in `substitute`.
> +    See https://nixos.org/manual/nixpkgs/stable/#fun-substitute

After reading [Philip's reply](https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2043165149), I'm convinced that `--subst-var-by` is better :)
