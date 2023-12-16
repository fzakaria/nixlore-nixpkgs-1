From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:27:20 +0000
Message-ID: <272380.rc1428608286@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428608286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,137 @@
> [...]
> +
> +## Environment {#gradle-environment}
> +
> +The Gradle setup hook accepts the following environment variables:
> +
> +- `mitmCache` - the MITM proxy cache imported using `gradle.fetchDeps`
> +- `mitmCachePort` - the MITM proxy port to be used (defaults to 1337)
> +- `gradleFlags` - command-line flags to be used for every Gradle

Typical environment variables in linux would look like MITM_CACHE, MITM_CACHE_PORT or GRADLE_FLAGS.

I think you mean that those are not interpolated via nix code, right?
