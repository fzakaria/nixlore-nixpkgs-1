From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 21 Jan 2026 11:02:11 +0000
Message-ID: <404187.c3777481374@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3777481374
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404187`
Commit: `0f08cfd8b33f9e014f188fd3c6677f73ca0b7b3c`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- suwayomi-server
- suwayomi-webui

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

suwayomi-webui
<pre>[1/5] Validating package.json...
[2/5] Resolving packages...
[3/5] Fetching packages...
[] 0/1338[] 200/1338[] 496/1338[] 828/1338[] 1142/1338[4/5] Linking dependencies...
warning &quot; &gt; @redux-devtools/extension@3.3.0&quot; has unmet peer dependency &quot;redux@^3.1.0 || ^4.0.0 || ^5.0.0&quot;.
warning &quot; &gt; mui-nested-menu@4.0.1&quot; has incorrect peer dependency &quot;@mui/material@^5.0.0 || ^6.0.0&quot;.
warning &quot; &gt; vite-plugin-pwa@1.1.0&quot; has unmet peer dependency &quot;workbox-build@^7.3.0&quot;.
warning Workspaces can only be enabled in private projects.
[] 1338/1338[] 0/1875[] 0/79[] 79/79[] 0/2849[] 552/2849[] 1120/2849[] 2849/2849[5/5] Building fresh packages...
$ husky
Usage:
  husky install [dir] (default: .husky)
  husky uninstall
  husky set|add &lt;file&gt; [cmd]
warning You don&#x27;t appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ tsx tools/scripts/setupEnvFiles.ts
(id= root env) .env file created from .env.template. (template: /build/source/.env.template, target: /build/source/.env)
/bin/sh: vite: not found
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
