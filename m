From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 08 Jul 2024 02:15:58 +0000
Message-ID: <272380.rc1667866193@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667763283@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667763283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667866193
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,199 @@
> [...]
> +    derivation's bash code instead.
> +- `gradleBuildTask` - the Gradle task to be used for building the
> +  package. Defaults to `assemble`.
> +- `gradleCheckTask` - the Gradle task to be used for checking the
> +  package if `doCheck` is set to `true`. Defaults to `test`.
> +- `gradleUpdateTask` - the Gradle task to be used for fetching all of
> +  the package's dependencies in `gradle.updateDeps`. Defaults to
> +  `nixDownloadDeps`.

I reworded it to "task (or tasks)"
