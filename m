From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mention pull requests in merge commits (Feature request)
Date: Fri, 10 Jan 2025 09:39:23 +0000
Message-ID: <372608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372608
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a QOL feature request for the NixPkgs system.

It would be useful to get a notification in a pull request when it is merged into a production branch.
Most people (I hope) aren't using NixPkgs/Master, but pull requests are mostly merged into Master, so it's unclear when a pull request is actually available to users.

I propose that when the changes from a pull request are merged into one of the stable or unstable branches, the commit should mention the pull request, which will show up in the pull request's feed

Example:
```
Pull request #1234 created, reviewed, and merged into Master
Master merged into Staging
Hydra build passes
Staging merged into NixOS-Unstable. Message should include "#1234"
Which adds to the pull request thread
```

I don't think I properly understand how changes are merged into prod, so correct me where I'm wrong

Another way to do this would be with a bot, that draws from https://nixpk.gs/pr-tracker.html and https://status.nixos.org/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372608
