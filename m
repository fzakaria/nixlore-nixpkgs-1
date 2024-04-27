From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 15:37:21 +0000
Message-ID: <301354.c2080923465@nixpkgs.nixlore.dev>
In-Reply-To: <301354@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#issuecomment-2080923465
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build passed on aarch64-darwin before the last force push, x86_64-darwin is still going. Should I re-run again? I didn't see much change in the last force push.

Probably not. The last force push changed it to use the setup hooks from libiconvReal, but they’re identical to the existing hooks. (Did that last build include the `kyuaSetupHook` change? That might be worth testing at least on aarch64-darwin if it gets past the first build of libiconv-darwin.)
