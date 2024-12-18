From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wluma:_4.4.0_=E2=86=92_4.5.1?=
Date: Wed, 18 Dec 2024 15:32:41 +0000
Message-ID: <366110.c2551629327@nixpkgs.nixlore.dev>
In-Reply-To: <366110@nixpkgs.nixlore.dev>
References: <366110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366110#issuecomment-2551629327
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, does this bump fix any significant bugs that users cannot be expected to bear until 25.05?

We generally only backport to stable if there is good reason to. Users who want the latest and greatest at all times should use the rolling channel.

Regardless of that please adjust your commit messages to follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) where you prefix the commit message with the name of the component you changed followed by a column.

e.g. `component: change x about it in order to y` or `package: 0.1.0 -> 0.2.0`

Reword your commits using an interactive rebase and then force-push them to your branch.

Please ideally also just cherry-pick the commit that bumped wluma in unstable using `-X`. It simplest to just add (or request) a backport label on the original PR which makes a bot create a backport PR automatically.
