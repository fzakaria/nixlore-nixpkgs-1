From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 01:34:59 +0000
Message-ID: <405745.c2868205842@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868205842
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Do you think it’s a wise idea to add a check to https://github.com/NixOS/nixpkgs/blob/f29478615df560f396c342ceb55083601c3f5ac5/ci/eval/default.nix#L118-L121 that allows certain kinds of warnings through? Or is there another way we should approach it?
