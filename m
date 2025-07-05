From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fido2-manage:_0-unstable-2024-11-22_=E2=86=92_0?= =?utf-8?q?-unstable-2025-06-06?=
Date: Sat, 05 Jul 2025 21:30:47 +0000
Message-ID: <420213.c3040287525@nixpkgs.nixlore.dev>
In-Reply-To: <420213@nixpkgs.nixlore.dev>
References: <420213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420213#issuecomment-3040287525
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not like the dependency on Xterm. As is, `$TERM` gets preferred, but it is still a dependency.

I do not like it either, but I think we should avoid patching it in nixpkgs, and prefer submitting PRs upstream to fix it.
As things stand, I don't think it should be a blocking issue for this PR.
