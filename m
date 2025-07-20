From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sun, 20 Jul 2025 06:30:00 +0000
Message-ID: <421125.rc2217625473@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.87977474f180@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.87977474f180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2217625473
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -28,6 +28,10 @@
> 
> +- Metadata identifier CPE has been added, which enables vulnerability search and partial SBOM generation. Maintainers are urged to enrich their drv.meta in order to contain a matchable `drv.meta.identifiers.cpeParts.vendor` and to cross check their `drv.meta.identifiers.v1.cpe` for completeness.
> +
> +- Metadata identifier pURL has been added, which enables a SBOM generation. Maintainers are urged to check their `drv.meta.identifiers.v1.purl` for completeness.

```suggestion
- Metadata identifier pURL (https://github.com/package-url/purl-spec) has been added, which enables a SBOM generation. Maintainers are urged to check their `drv.meta.identifiers.v1.purl` for completeness.
```
