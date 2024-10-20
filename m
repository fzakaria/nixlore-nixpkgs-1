From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: use pytestCheckHook
Date: Sun, 20 Oct 2024 22:32:26 +0000
Message-ID: <348185.r2380688486@nixpkgs.nixlore.dev>
In-Reply-To: <348185@nixpkgs.nixlore.dev>
References: <348185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348185#pullrequestreview-2380688486
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello! The diff looks good, but I encourage you to modify your commit messages to [use our commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). I also encourage you to remove the merge commit (go to your branch, use `git reset --hard HEAD~1` to remove the most recent commit made, then `git push --force-with-lease`), since it can pollute the commit history.

Otherwise, this is stellar for a first contribution.
