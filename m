From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: init at 10.0.0
Date: Wed, 08 Jan 2025 17:15:39 +0000
Message-ID: <371832.c2578203752@nixpkgs.nixlore.dev>
In-Reply-To: <371832@nixpkgs.nixlore.dev>
References: <371832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371832#issuecomment-2578203752
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched `stylelint-lsp` to use `pnpm_10` [outside of this PR](https://github.com/gepbird/nixpkgs/commit/6a90e65157b50d058484b95b10e890abf42e4caa), it builds and works.

`nixpkgs-review` is broken again and shows 0 rebuilds, but CI shows `pnpm` and `pnpm_10` which is good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371832`
