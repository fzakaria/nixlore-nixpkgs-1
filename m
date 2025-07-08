From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Tue, 08 Jul 2025 07:37:41 +0000
Message-ID: <422796.r2996372648@nixpkgs.nixlore.dev>
In-Reply-To: <422796@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#pullrequestreview-2996372648
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thanks for the PR. I will invite you to read the contributing guide to learn how to properly format a pull request, the commit message and the pr title.

At a glance, what you should do here is:

1. Split the commits, you cannot mix the scope. There must be only one commit for adding you in the maintainer list, 1 commit for each derivation you're adding.
2. The commit messages must be formatted accordingly
3. There's no need to close this PR and create a new one, everything could be done in here and you will need to use `git rebase` and rewrite the history.

Feel free to reach out if you need some help.
