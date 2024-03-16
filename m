From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] check-by-name: Update .envrc to avoid using deprecated command
Date: Sat, 16 Mar 2024 02:45:07 +0000
Message-ID: <296324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296324
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I hope this isn't too trivial of a change! I'm new to contributing to nixpkgs and am not familiar with how much CI is going to get triggered by making a PR on master.

I tried to follow the branch and commit style I saw on some of your previous PRs / commits.

## Description of changes

Noticed the following warning:

```
direnv: `nix_direnv_watch_file` is deprecated - use `watch_file`
```

Which seems to come from here:

https://github.com/nix-community/nix-direnv/blob/6455f38a8dcf731dccd69aabef3f85ac962bfa8d/direnvrc#L207

So this commit just updates the `.envrc` to use the new command by default.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/296324
base-commit: 299d4668ba61600311553920d9fd9c102145b2cb
