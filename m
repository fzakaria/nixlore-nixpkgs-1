From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] ente-auth: 4.3.5 -> 4.3.6
Date: Tue, 03 Jun 2025 19:46:02 +0000
Message-ID: <413703.c2936926250@nixpkgs.nixlore.dev>
In-Reply-To: <413703@nixpkgs.nixlore.dev>
References: <413703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413703#issuecomment-2936926250
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413703`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache

  :white_check_mark: 9 packages built:

- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- hiddify-app
- hiddify-app.debug
- hiddify-app.pubcache
- intiface-central
- intiface-central.debug
- intiface-central.pubcache

Those packages are broken on release-25.05 and master, no new failures
