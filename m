From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.3 -> 0.3.4
Date: Thu, 10 Oct 2024 14:52:04 +0000
Message-ID: <347599.c2405343135@nixpkgs.nixlore.dev>
In-Reply-To: <347599@nixpkgs.nixlore.dev>
References: <347599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347599#issuecomment-2405343135
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347599`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lmstudio

### `x86_64-linux`

  :white_check_mark: 1 package built:

- lmstudio

---

Did they change the URL for aarch64-darwin?
it seems to be now:

https://releases.lmstudio.ai/darwin/arm64/0.3.4/3/LM-Studio-0.3.4-arm64.dmg

instead of

https://releases.lmstudio.ai/darwin/arm64/0.3.4/LM-Studio-0.3.4-arm64.dmg

They finally added the build revision into the URL for aarch64-darwin, too. Did you test it beforehand? I suspect, it did not ever work with the current URL in the PR.
