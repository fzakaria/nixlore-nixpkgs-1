From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2025-05-12 -> 2025-05-26
Date: Mon, 26 May 2025 18:14:19 +0000
Message-ID: <408835.c2910385424@nixpkgs.nixlore.dev>
In-Reply-To: <408835@nixpkgs.nixlore.dev>
References: <408835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408835#issuecomment-2910385424
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A new version is out: https://github.com/rust-lang/rust-analyzer/releases/tag/2025-05-26

I updated the PR.

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- ra-multiplex
- rust-analyzer
- rust-analyzer-unwrapped
- vimPlugins.YouCompleteMe
- vscode-extensions.rust-lang.rust-analyzer
- ycmd

---

> > A new version is out: https://github.com/rust-lang/rust-analyzer/releases/tag/2025-05-26
>
> Is there any way to make @r-ryantm catch these predictable and scheduled updates more precisely? Every time when the bot lags, there will be some human opening a PR, and someone else does a review, and let another one merges it. The whole process requires 3 people and 2 interactions and can easily "timeout" to the next week, and we need to redo the whole process. While the bot update only requires 1 person and 0 interactions (would be even better if there is more maintainers!), and the bot can also renew the PR on new versions without costing human power. But the bot will give up if there is an active PR, even if it should be the same as the bot's change.

Should I not have opened the PR? Is there a way to nudge the bot to open the PR or should we just have waited?
