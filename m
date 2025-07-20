From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sun, 20 Jul 2025 06:28:52 +0000
Message-ID: <421125.rc2217623696@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.87977474f180@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.87977474f180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2217623696
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -28,6 +28,10 @@
> 
> +- Metadata identifier CPE has been added, which enables vulnerability search and partial SBOM generation. Maintainers are urged to enrich their drv.meta in order to contain a matchable `drv.meta.identifiers.cpeParts.vendor` and to cross check their `drv.meta.identifiers.v1.cpe` for completeness.

```suggestion
- Metadata identifier Common Platform Enumeration (CPE) has been added, which enables vulnerability search and partial Software Bill Of Materials (SBOM) generation. Maintainers are urged to enrich their `drv.meta` in order to contain a matchable `drv.meta.identifiers.cpeParts.vendor` and to cross check their `drv.meta.identifiers.v1.cpe` for completeness.
```
