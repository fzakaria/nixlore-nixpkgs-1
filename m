From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] lesspipe: 2.11 -> 2.14
Date: Wed, 08 Jan 2025 21:22:54 +0000
Message-ID: <372222.c2578695140@nixpkgs.nixlore.dev>
In-Reply-To: <372222@nixpkgs.nixlore.dev>
References: <372222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372222#issuecomment-2578695140
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs merging so that #371214, with a security fix, can be backported too. (I could also do the cherrypicks in a single PR by hand, but that's more annoying than clicking around on GitHub...)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372222`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lesspipe
