From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] No more mass pings due to the wrong base branch [skip treewide]
Date: Thu, 10 Oct 2024 00:39:20 +0000
Message-ID: <347626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347626
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an intentional final mass ping to make a PSA to everybody who's been plagued by unnecessary mass pings for all these years, because it won't happen any longer!

This is because [since](https://github.com/NixOS/nixpkgs/pull/336261) [recently](https://github.com/NixOS/nixpkgs/pull/347610), we're not using the GitHub-native `CODEOWNERS` file, but rather the custom [`ci/OWNERS`](https://github.com/NixOS/nixpkgs/blob/master/ci/OWNERS) and a smart [GitHub Action workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/codeowners.yml) to check it and request reviews based on it, with the major benefits of:
- When the wrong base branch is chosen, no mass ping is triggered, instead a [helpful message](https://github.com/NixOS/nixpkgs/pull/347626#issuecomment-2403675683) (and only if the user doesn't immediately fix it)
- Code owners don't need to have write access

Please spread the news that we can freely set and change the base branch now without worrying about filling up notification inboxes, and encourage more people to add themselves as code owners :rocket:

And if you spot any issues, let me know, I'll be tending to it

---

##### Original description:

Add support for Windows by changing all files to use CRLF as the file ending. Who knew it would be this simple!

---

This was sponsored by [Antithesis](https://antithesis.com/) and [Tweag](https://www.tweag.io/)! :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347626
base-commit: bb752745b2f44ebe6a70d5494af3101c739b3811
