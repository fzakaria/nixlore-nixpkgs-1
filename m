From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 15 May 2025 20:03:19 +0000
Message-ID: <407434.rc2091880547@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2091880547
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -871,6 +871,251 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +* `denoInstallFlags`: Flags passed to `deno install`.
> +Defaults to `[ "--allow-scripts" "--frozen" ]` for `buildDenoDeps`
> +and `[ "--allow-scripts" "--frozen" "--cached-only" ]` for `buildDenoPackage`
> +
> +#### Private registries {#javascript-buildDenoPackage-private-registries}
> +There are currently 2 options, which enable the use of private registries in a `buildDenoPackage` derivation.
> +
> +**`denoDepsImpureEnvVars`**:

Please use definition lists for documenting arguments
