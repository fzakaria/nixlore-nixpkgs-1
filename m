From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.6.0
Date: Sat, 12 Jul 2025 18:58:27 +0000
Message-ID: <424646.r3013465293@nixpkgs.nixlore.dev>
In-Reply-To: <424646@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646#pullrequestreview-3013465293
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Great to see another fellow Belgian contributing to `nixpkgs`: welcome! 😊

Thanks again for your contributions! I'd recommend (re)reading the [contributing guide](https://nixos.org/manual/nixpkgs/stable/#chap-contributing) to familiarise yourself with how to properly structure a pull request, including the commit messages and the PR title.

Here’s what you should do to improve this PR:

1. **Split the commits**: each change should have its own commit. For example:

   * One commit for adding yourself to `maintainers`.
   * One commit per new package or derivation you’re adding.

2. **Format the commit messages properly**: follow the conventions outlined in the contributing guide.

3. **No need to open a new PR**: all of this can be fixed within the current one by using `git rebase` to rewrite the commit history. I am a bit sad to see that you closed your previous PR https://github.com/NixOS/nixpkgs/pull/422796 without notice, especially since I took the time to leave detailed feedback on each point. Could you share why you decided to open a new PR instead of continuing with the original one? Please don't reopen a new PR from now on.

If you need help with any of that, feel free to reach out — happy to assist!
