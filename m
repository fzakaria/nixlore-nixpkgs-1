From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Fri, 20 Oct 2023 08:19:11 +0000
Message-ID: <261820.c1772290905@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1772290905
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest patch does fix the `nodejs` test failures (thanks to `__darwinAllowLocalNetworking = true;`, I assume) but the `iosevka` custom build still fails with the same error:

```
npm ERR! sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
npm ERR! make: *** [../node-addon-api/nothing.target.mk:160: Release/nothing.a] Error 126
```
