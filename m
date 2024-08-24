From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Sat, 24 Aug 2024 16:47:38 +0000
Message-ID: <336890.c2308453273@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2308453273
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's exactly how I do merges, e.g. [9edd5dd](https://github.com/NixOS/nixpkgs/commit/9edd5ddbd2453e22d4c4820992563c7ba0930f7a) right now. I don't see the need for a branch name here.

That’s a squash merge, right? I dislike those for other reasons since I tend to split my commits up pretty carefully, but they do have better messages.

> BTW, in GitLab one can override the default merge PR template. I'm not sure if it can be done here.

I thought no, but it looks like yes! https://github.blog/changelog/2022-08-23-new-options-for-controlling-the-default-commit-message-when-merging-a-pull-request/

We can set the merge commit default to “Pull request title and description”. I think that would be better. We’d need an org owner to do it, I suppose, and I don’t know how we’d get consensus for it. I’ll bring it up on Matrix.
