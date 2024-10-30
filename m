From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: fix darwin builds
Date: Wed, 30 Oct 2024 17:29:52 +0000
Message-ID: <352305.r2405744813@nixpkgs.nixlore.dev>
In-Reply-To: <352305@nixpkgs.nixlore.dev>
References: <352305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352305#pullrequestreview-2405744813
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352305`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wrangler

Seems like ofborg is having an issue with patchelf involving musl still.
