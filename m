From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 01 Dec 2026 19:58:42 +0000
Message-ID: <376299.c7323803851@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-7323803851
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding `cache pm`, I can say from experience with `bun2nix` that if you use a custom program to manipulate the cache, you should be prepared for it to break on updates and require fixing relatively often. If the `cache pm` commands work then those would likely be less of a maintenance burden. The only downside I can see is that if upstream breaks those commands, there may not be an easy fix/it may require blocking a bun update till a further release or something like that.

The application i bundle with the `cache pm` commands has a lot of custom package patches and local workspace packages and it all works fine through the cache commands, so fairly complex packages/dependencies should be simple.
