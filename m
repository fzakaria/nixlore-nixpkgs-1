From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Fri, 16 Aug 2024 05:14:28 +0000
Message-ID: <334638.rc1719321503@nixpkgs.nixlore.dev>
In-Reply-To: <334638.rc1719140829@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.rc1719140829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1719321503
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -27,5 +27,43 @@ stdenv.mkDerivation rec {
> [...]
> +      * The libolm deprecation notice:
> +        <https://gitlab.matrix.org/matrix-org/olm/-/blob/6d4b5b07887821a95b144091c8497d09d377f985/README.md#important-libolm-is-now-deprecated>
> +
> +      * The warning from the cryptography code used by libolm:
> +        <https://gitlab.matrix.org/matrix-org/olm/-/blob/6d4b5b07887821a95b144091c8497d09d377f985/lib/crypto-algorithms/README.md>
> +
> +      * The blog post disclosing the details of the known vulnerabilities:
> +        <https://soatok.blog/2024/08/14/security-issues-in-matrixs-olm-library/>

For what it’s worth, here is the single time the Nixpkgs manual references `knownVulnerabilities`:

> Nix comes with certain defaults about which packages can and cannot be installed, based on a package’s metadata. By default, Nix will prevent installation if any of the following criteria are true:
>
> …
>
> * The package has known security vulnerabilities but has not or can not be updated for some reason, and a list of issues has been entered in to the package’s `meta.knownVulnerabilities`.
