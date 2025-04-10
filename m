From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhydrogen: init at 0-unstable-2025-04-06 (bbca575b)
Date: Thu, 10 Apr 2025 10:26:49 +0000
Message-ID: <397183.rc2037031907@nixpkgs.nixlore.dev>
In-Reply-To: <397183.patch.a17269996591@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev> <397183.patch.a17269996591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183#discussion_r2037031907
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  checkPhase = ''
> +    tests/tests
> +  '';
> +
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
> +  meta = {
> +    description = "A lightweight, secure, easy-to-use crypto library suitable for constrained environments.";

```suggestion
    description = "Lightweight, secure, easy-to-use crypto library suitable for constrained environments";
```
See [pkgs/README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

> Not start with the definite or an indefinite article.
> ...
> Not end with a period (or any punctuation for that matter).
