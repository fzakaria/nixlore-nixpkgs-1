From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Tue, 16 Apr 2024 01:58:48 +0000
Message-ID: <303286.c2058098446@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2058098446
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a hope that I might be able to get cctools and ld64 updated for the release, but they’re going to have to wait because the refactoring I’m doing along with the update is too much change this close to the release. I was hoping https://github.com/NixOS/nixpkgs/pull/301354 could make it, but it’s probably going to have to wait.

> Agreed, I was thinking of updating the default LLVM version but it was decided to not do that until after 24.05 for a similar reason. We don't want sudden regressions before a release. Maybe after a release and it isn't backported then that would be fine.

Darwin will be updating as well (since the plan after last year’s stdenv work was to do the update annually). If it helps make things easier, I can wait until after Linux is updated. I wouldn’t do the update on Darwin anyway until the 18.1.x update cycle ends to avoid requiring LLVM 18 updates go through staging.
