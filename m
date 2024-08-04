From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: fix wasm with common opts
Date: Sun, 04 Aug 2024 14:07:54 +0000
Message-ID: <332170.c2267556684@nixpkgs.nixlore.dev>
In-Reply-To: <332170@nixpkgs.nixlore.dev>
References: <332170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332170#issuecomment-2267556684
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR LGTM. I got the config error on current `master` and the build for `firefox` is already way past it. I'm building `firefox` (and run `nixpkgs-review` on the buildserver)  right now for `x86_64-linux` and can merge after they succeed. Or someone else merges before it ;-)
