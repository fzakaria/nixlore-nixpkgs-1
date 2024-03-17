From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sun, 17 Mar 2024 20:08:58 +0000
Message-ID: <287846.c2002601741@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2002601741
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR (https://github.com/ROCm/composable_kernel/pull/1134) is not in the ROCm release tagged for 6.0.2 yet, and simply adding the correct include files to the `migraphx` build is not enough to make it build.

I'll see what they say in the issue that I opened, but it looks like marking `migraphx` as broken until there are tagged releases that work might be sensible.
