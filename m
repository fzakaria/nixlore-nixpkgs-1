From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [Backport release-24.11] ceph: 19.2.0 -> 19.2.1
Date: Sat, 08 Mar 2025 00:11:31 +0000
Message-ID: <388087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388087
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #381075 including several cherry-picks and one commit with partial picks to keep the code in sync with master, which, looking at the current date is probably not going to be useful to anyone as a new NixOS version is more likely to hit before another Ceph version.
Either way, this is the exact version that I have already tested in the original PR on 24.11, minus the *trustme* version, since that one is the current one in 24.11.

~~This is currently a draft, just so that nobody else starts working on the same backport while my tower is still compiling Ceph (and the linux kernel that's not built by upstream hydra, but which is required to run the tests on this commit).
I'll undraft it as soon as those tests are done.~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388087
base-commit: 570a687f2c3df96b7077fbc5e4e2675c811f12d0
