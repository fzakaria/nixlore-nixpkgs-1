From: "reinthal" <reinthal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Sat, 28 Dec 2024 10:13:45 +0000
Message-ID: <365364.c2564288160@nixpkgs.nixlore.dev>
In-Reply-To: <365364@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364#issuecomment-2564288160
X-GitHub-Login: reinthal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sayidabyan For brave (and any other chromium based browser) you can still bypass this option using the following command when launching the app from commandline

```bash
brave --js-flags=--no-decommit-pooled-pages
```

see this discussion https://github.com/tpwrules/nixos-apple-silicon/pull/259
