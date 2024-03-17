From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-llvm-cov: 0.6.7 -> 0.6.9
Date: Sun, 17 Mar 2024 05:10:41 +0000
Message-ID: <296387.r1941375358@nixpkgs.nixlore.dev>
In-Reply-To: <296387@nixpkgs.nixlore.dev>
References: <296387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296387#pullrequestreview-1941375358
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine, as usual. Tested the new `--branch` option for branch coverage by getting `rustc 1.78.0-nightly (c67326b06 2024-03-15)` from fenix, and it seems to work too. (~~I guess the PR description [here](https://github.com/taiki-e/cargo-llvm-cov/pull/356) saying it needs "2024-03-16+" was just a typo?~~ [This is expected](https://github.com/taiki-e/cargo-llvm-cov/issues/8#issuecomment-2002313364).)

Reviewed-by: CobaltCause <CobaltCause@users.noreply.github.com>
