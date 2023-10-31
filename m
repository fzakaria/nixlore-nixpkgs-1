From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Tue, 31 Oct 2023 16:46:04 +0000
Message-ID: <262648.rc1377890400@nixpkgs.nixlore.dev>
In-Reply-To: <262648@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1377890400
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/build-helpers.chapter.md b/doc/build-helpers/build-helpers.chapter.md
> @@ -0,0 +1,106 @@
> [...]
> +})
> +```
> +
> +and call it the same way in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix).
> +
> +:::
> +
> +Should there be a need to modify the result derivation, `lib.customisation.extendMkDerivationModified` additionally takes a derivation modification function as the first argument. See the definition of `buildPythonModule`/`buildPythonApplication` in [`pkgs/development/interpreters/python/mk-python-derivation.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix) for practical use cases.

Same here, don't link into internal Nixpkgs files from the user docs. If you just need it for an example you could link to a the file on a specific commit though.
