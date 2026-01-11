From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 11 Jan 2026 07:07:22 +0000
Message-ID: <376299.rc2679292134@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2654471605@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2654471605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2679292134
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -502,6 +502,142 @@ Changes can include workarounds or bug fixes to existing PNPM issues.
> [...]
> +    runHook postBuild
> +  '';
> +}
> +```
> +
> +#### Additional Bun Commands and settings {#javascript-bun-extraCommands}
> +
> +If you require setting an additional Bun configuration setting (such as `--dry-run` or similar),

It could honestly just be something like a sed command or something else to change dep versions and the like.
