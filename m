From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] deno.fetchDeps: init
Date: Mon, 06 Jan 2025 18:19:12 +0000
Message-ID: <358252.c2573660744@nixpkgs.nixlore.dev>
In-Reply-To: <358252@nixpkgs.nixlore.dev>
References: <358252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358252#issuecomment-2573660744
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I tried this PR out to build a deno package and unfortunately ran into errors. I'm trying out deno for the first time with this PR so this may be user error.

 Here's the commit that tries this package: https://github.com/antholeole/home-server/commit/8cb9a50ee135e144d5f673c6e436ec5410641515 

when building `nix build .#server`, I get the following error:

```
Error getting response at https://registry.npmjs.org/@tldraw%2fstate for package "@tldraw/state": An npm specifier not found in cache: "@tldraw/state", --cached-only is specified.
```

I may attempt to debug further but leaving this here for future readers.

As for the API this is very usable and easy, thanks for the work you did here.
