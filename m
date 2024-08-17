From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: 2.0.0-rc.2 -> 1.7.1-unstable-2024-08-16
Date: Sat, 17 Aug 2024 23:34:35 +0000
Message-ID: <335334.r2244166849@nixpkgs.nixlore.dev>
In-Reply-To: <335334@nixpkgs.nixlore.dev>
References: <335334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335334#pullrequestreview-2244166849
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 335334` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)                                                                                                                                                                                                                                                                           2 packages marked as broken and skipped:

- modrinth-app
- modrinth-app-unwrapped                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       2 packages failed to build:

- kiwitalk
- surrealist                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   3 packages built:

- cargo-tauri
- gitbutler
- pot

`modrinth-app` does build (fixes #335450). `kiwitalk` and `surrealist` fail with the infamous
> error[E0282]: type annotations needed for `Box<_>`

so not the fault of this PR

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
