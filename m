From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 26 Jun 2024 22:40:35 +0000
Message-ID: <272380.rc1655596948@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428608286@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428608286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1655596948
X-GitHub-Login: chayleaf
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

These are environment variables, i.e. you can set it in a `mkDerivation` call
