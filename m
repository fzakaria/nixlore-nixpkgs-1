From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release-combined: drop ZFS+i686 from blockers
Date: Mon, 23 Oct 2023 14:45:31 +0000
Message-ID: <262951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262951
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state is certainly very wrong - testing ZFS only on i686. I suspect it was a typo (?) in commit 2de3caf01109891.

The current practical problem is that the test fails, though in a part that looks cross-platform (which adds confusion): https://hydra.nixos.org/build/239290208#tabs-buildsteps

_The usual checklist doesn't really apply here._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262951
base-commit: 58c53b1a5461a61d0f7ed95713bb729075c71238
