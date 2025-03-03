From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket-bin: init at 8.16, maintainers: add dpk
Date: Mon, 03 Mar 2025 20:02:58 +0000
Message-ID: <386715.rc1978120503@nixpkgs.nixlore.dev>
In-Reply-To: <386715.patch.8072d495599b@nixpkgs.nixlore.dev>
References: <386715@nixpkgs.nixlore.dev> <386715.patch.8072d495599b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386715#discussion_r1978120503
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/bin.nix b/pkgs/development/interpreters/racket/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "racket-bin";
> +  version = "8.16";
> +  src =
> +    {
> +      aarch64-darwin = fetchurl {
> +        url = "https://download.racket-lang.org/releases/${version}/installers/racket-${version}-aarch64-macosx-cs.dmg";
> +        sha256 = "a15727e5eb8da18d81839c9f552e388217d49917a86298a83c9d280b249de8f7";

```suggestion
        hash = "a15727e5eb8da18d81839c9f552e388217d49917a86298a83c9d280b249de8f7";
```
