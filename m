From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Fri, 16 Aug 2024 08:39:36 +0000
Message-ID: <334638.rc1719544846@nixpkgs.nixlore.dev>
In-Reply-To: <334638.rc1719140829@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.rc1719140829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1719544846
X-GitHub-Login: numinit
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

> Also, just relying on CVEs seems like a derailment to me. 

If you'd like to directly address what I was asking, which read:

> can we point to any existing policy that expresses whether we shouldn't use the library or, conversely, shouldn't heavily weigh the blogpost's case 

Then you might say:

> see for examples, gogs or googleearth-pro

Thanks for the answer, those are good examples. Here's gogs, which had an announcement: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/version-management/gogs/default.nix#L49
