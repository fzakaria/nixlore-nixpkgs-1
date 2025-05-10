From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 14:36:27 +0000
Message-ID: <405745.c2868936494@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868936494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate everything about this. We have no mechanism to nudge people and instead have to either develop a scripted approach or do the work in a small group that cares.

> migrate the simple cases

Yeah, the problem is with the packages that don't set `format` at all. But I suppose with tree-sitter you can find those as well.
