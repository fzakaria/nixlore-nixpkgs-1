From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: Add GHC deprecation policy
Date: Wed, 21 May 2025 19:14:38 +0000
Message-ID: <409512.rc2100992447@nixpkgs.nixlore.dev>
In-Reply-To: <409512.patch.a5bbc5046bdb@nixpkgs.nixlore.dev>
References: <409512@nixpkgs.nixlore.dev> <409512.patch.a5bbc5046bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409512#discussion_r2100992447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -161,6 +161,25 @@ completely incompatible with packages from `haskellPackages`.
> [...]
> +   * the currently recommended ghcup version
> +2. GHC versions might need to be kept longer if there are in-tree consumers of those versions. We will coordinate with the maintainers of those dependencies to find a way forward.
> +3. Deprecations will be announced in the release notes of NixOS stable releases before affecting the next release. (Potentially only tentative if removal is not sure.)
> +
> +#### Minor GHC versions {#minor-ghc-deprecation}
> +
> +1. For every major version we have a default minor version. When new minor versions get released and added the default version will update to the new minor version as soon as viable without breakage.
> +2. Older minor versions for a supported major version will only be kept around if they are the last supported GHC version of a major Stackage LTS release.

```suggestion
Every major version has a default minor version. The default minor version will be updated as soon as viable without breakage.

Older minor versions for a supported major version will only be kept, if they are the last supported version of a major Stackage LTS release.
```
