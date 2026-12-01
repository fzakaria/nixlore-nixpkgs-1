From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 01 Dec 2026 19:25:44 +0000
Message-ID: <376299.r6138147005@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#pullrequestreview-6138147005
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some small tweaks I noticed.

Regarding `cache pm`, I can say from experience with `bun2nix` that if you use a custom program to manipulate the cache, you should be prepared for it to break on updates and require fixing relatively often. If the `cache pm` commands work then those would likely be less of a maintenance burden. The only downside I can see is that if upstream breaks those commands, there may not be an easy fix/it may require blocking a bun update till a further release or something like that.

Edit to prevent pings: As long as you're good with the maintenance required it's a non issue as far as I'm concerned, just wanted to give my 2c
