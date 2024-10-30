From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: un-decimate for 24.11
Date: Wed, 30 Oct 2024 13:20:06 +0000
Message-ID: <352370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352370
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/pull/341219 has shown a couple of bugs and is likely to have some left that need broad user testing to find.

We really don't want to ship a broken steam on 24.11 though.

I proposed to partially revert this in https://github.com/NixOS/nixpkgs/pull/352004 but @K900 pointed out that this misses some details at which point I'm thinking of doing a clean revert instead.

@K900 proposed to revert this on 24.11 only after branch-off and keep the current status-quo on unstable until then which I find acceptable but needs coordination with the release managers I think (cc @RossComputerGuy @Mic92). This issue exists to record this and keep as a reminder in the 24.11 milestone.

cc @mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352370
