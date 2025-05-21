From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wrangler_3.80.1_=E2=86=92_4.16.0?=
Date: Wed, 21 May 2025 00:22:27 +0000
Message-ID: <409155.c2896119333@nixpkgs.nixlore.dev>
In-Reply-To: <409155@nixpkgs.nixlore.dev>
References: <409155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409155#issuecomment-2896119333
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and RE: [#377334](https://github.com/NixOS/nixpkgs/pull/377334)'s node not found error, I believe that's because wrangler wants pnpm 9.12.0, and the pnpm builder is using 9.15.9, and so our pnpm doesn't have the binary for the pnpm version that wrangler's package.json wants.

It's weird overriding pnpm though, because in my flake, it only works on nixpkgs commit ``e03df76c3a8ac2119f45ff18c9b994513dbb7a4c``
