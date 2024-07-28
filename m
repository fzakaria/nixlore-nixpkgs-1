From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: check-by-name fails when editing a merged PR
Date: Sun, 28 Jul 2024 00:33:43 +0000
Message-ID: <330543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330543
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I edited the PR description to match the committed changes and list the testing done. The PR was already merged and branch deleted but i wanted the PR to be accurate to what the change was at merge time.

https://github.com/NixOS/nixpkgs/actions/runs/10127461463

note the format check also fails https://github.com/NixOS/nixpkgs/actions/runs/10127461462 as does the tidy check https://github.com/NixOS/nixpkgs/issues/330546

PR https://github.com/NixOS/nixpkgs/pull/318226
```
Run # This checks for mergeability of a pull request as recommended in
Checking whether the pull request can be merged
GitHub is still computing whether this PR can be merged, waiting 5 seconds before trying again (4 retries left)
Checking whether the pull request can be merged
GitHub is still computing whether this PR can be merged, waiting 10 seconds before trying again (3 retries left)
Checking whether the pull request can be merged
GitHub is still computing whether this PR can be merged, waiting 20 seconds before trying again (2 retries left)
Checking whether the pull request can be merged
GitHub is still computing whether this PR can be merged, waiting 40 seconds before trying again (1 retries left)
Checking whether the pull request can be merged
GitHub is still computing whether this PR can be merged, waiting 80 seconds before trying again (0 retries left)
Checking whether the pull request can be merged
Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com/
Error: Process completed with exit code 1.
```
### Steps To Reproduce
idk maybe.
1. create PR
2. merge PR
3. delete branch
4. edit PR description

### Expected behavior

0 failures, the PR already merged

### Notify maintainers

@philiptaron @infinisil

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330543
