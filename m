From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 23 Feb 2025 21:56:27 +0000
Message-ID: <376299.rc1966900214@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1966900214
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -525,6 +526,132 @@ pnpmDeps = pnpm.fetchDeps {
> [...]
> +
> +  bun --filter=@astrojs/language-server build
> +
> +  runHook postBuild
> +'';
> +```
> +
> +#### Additional PNPM Commands and settings {#javascript-bun-extraCommands}

PNPM should be swapped out here
