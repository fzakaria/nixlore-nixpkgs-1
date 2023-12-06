From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.sgmllib3k:_fix_source_access_?= =?utf-8?q?after_github_repo_being_=E2=80=A6?=
Date: Wed, 06 Dec 2023 07:42:57 +0000
Message-ID: <271831.c1842266314@nixpkgs.nixlore.dev>
In-Reply-To: <271831@nixpkgs.nixlore.dev>
References: <271831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271831#issuecomment-1842266314
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build python310Packages.sgmllib3k
> 
> Doesn't this break tests? Also, make sure the commit message matches the attribute name. Just updating the PR title isn't enough.

I don't have the git source available, therefore cannot figure out whether it's the change that makes the test fail. Disabled it for now.
