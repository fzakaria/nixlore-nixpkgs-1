From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: fix build on darwin, add mainProgram
Date: Sun, 12 May 2024 17:17:47 +0000
Message-ID: <310923.r2051419968@nixpkgs.nixlore.dev>
In-Reply-To: <310923@nixpkgs.nixlore.dev>
References: <310923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310923#pullrequestreview-2051419968
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 310923` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pidginPackages.tdlib-purple

  1 package failed to build:

- telepathy-haze

  2 packages built:

- pidgin (pidginPackages.pidgin)
- pidginPackages.purple-matrix

`telepathy-haze` fails due to unrelated compile error.

Reviewed-by: ghost <ghost@users.noreply.github.com>
