From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typespec: 0.64.0 -> 1.1.0
Date: Thu, 12 Jun 2025 18:26:52 +0000
Message-ID: <416124.c2967802745@nixpkgs.nixlore.dev>
In-Reply-To: <416124@nixpkgs.nixlore.dev>
References: <416124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416124#issuecomment-2967802745
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it didn't post the error logs:

```
┏━ 2 Errors:
 ⋮          WARN  GET https://registry.npmjs.org/@jridgewell/trace-mapping/-/trace-mapping-0.3.25.tgz error (ERR_PNPM_FETCH_503). Will retry in 1 minut…
┃        >  WARN  GET https://registry.npmjs.org/@inquirer/search/-/search-3.0.15.tgz error (ERR_PNPM_FETCH_503). Will retry in 1 minute. 1 retries lef…
┃        >  WARN  GET https://registry.npmjs.org/@esbuild/android-x64/-/android-x64-0.25.5.tgz error (ERR_PNPM_FETCH_503). Will retry in 10 seconds. 2 …
┃        >  WARN  GET https://registry.npmjs.org/@inquirer/figures/-/figures-1.0.12.tgz error (ERR_SOCKET_TIMEOUT). Will retry in 1 minute. 1 retries l…
┃        >  WARN  GET https://registry.npmjs.org/@inquirer/type/-/type-3.0.7.tgz error (ERR_SOCKET_TIMEOUT). Will retry in 1 minute. 1 retries left.
┃        >  WARN  GET https://registry.npmjs.org/@inquirer/select/-/select-4.2.3.tgz error (ERR_PNPM_FETCH_503). Will retry in 1 minute. 1 retries left.
┃        >  WARN  GET https://registry.npmjs.org/@esbuild/freebsd-arm64/-/freebsd-arm64-0.25.5.tgz error (ERR_PNPM_FETCH_503). Will retry in 1 minute. …
┃        >  ERR_PNPM_FETCH_503  GET https://registry.npmjs.org/@inquirer/input/-/input-4.1.12.tgz: Service Unavailable - 503
┃        > Progress: resolved 1210, reused 0, downloaded 145, added 148
┃        For full logs, run:
┃          nix log /nix/store/dd5ycyr0n7x3f5y028kiqr48xzxp9xdn-typespec-pnpm-deps.drv
```
