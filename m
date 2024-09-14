From: "Faeranne" <Faeranne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potentially deprecate or change source for Duckstation due to License Change
Date: Sat, 14 Sep 2024 21:43:18 +0000
Message-ID: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915
X-GitHub-Login: Faeranne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of Duckstation commit 7690675, they only permit *unmodified* distribution, and based on the readme as of that commit, `Please note that pre-configured settings and packages are considered modifications.` and the commit message states `Packaging is still **not** permitted, since it is effectively a modified/derived work.`  This has already been directed at AUR, and likely will be pointed at Nixpkgs for the same reason, should new code be packaged.  

## Suggestion

As of right now this probably needs to be a discussion, not a direct fix, but at the very least, until a fork is chosen, or a path is decided, probably best to point any attempts at updating Duckstation at this info, since it could potentially violate the new license.  Most software would best be covered by doing `patchelf` on the binary in this case, but given the author seems adamant on preventing *any* repackaging, for *any* reason, this probably warrants either discussion, or at least monitoring.  Old versions remain under GPLv3, and there are already forks showing up, but at least for me, it isn't clear what is a good next step.

## Maintainers

Pinging the maintainers, purely to keep things from getting lost.  I'm fairly sure they've both already seen this info, but incase I haven't missed an existing issue/discussion on this, wanna keep them looped in too:
@guibou @AndersonTorres

(PS: I have no idea for sure if this license change is even allowed or not.  Lead dev has stated he received permission from all contributors, but others are suggesting this is not the case?  Not sure it even really matters here.  If it's a legal change, something has to be decided here, if it isn't then nothing changes anyways)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341915
