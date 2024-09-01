From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[24.05]_backport_gradle:_8.7_=E2=86=92_8.8?=
Date: Sun, 01 Sep 2024 09:15:30 +0000
Message-ID: <338608.r2274257680@nixpkgs.nixlore.dev>
In-Reply-To: <338608@nixpkgs.nixlore.dev>
References: <338608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338608#pullrequestreview-2274257680
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not convinced this should be backported.

This appears to be quite a major version and it's not clear to me whether it's bug-compatible with 8.8 outside of the bugs that were explicitly fixed.

Could you explain why this would need to be backported? Are there any critical bugs or security issues fixed by this release that stable users cannot be expected to bear for another 2 months?
