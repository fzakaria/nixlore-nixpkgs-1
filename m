From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sun, 17 Mar 2024 17:43:37 +0000
Message-ID: <287846.c2002551541@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2002551541
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Since I don't have any ideas about how to get 'migraphx' to build, I have opened an issue about the build error upstream: https://github.com/ROCm/AMDMIGraphX/issues/2892~~

I am marking this as ready for review to get some feedback.
~~Maybe someone else has any ideas, maybe the solution for now is to just mark that package as broken and get this merged.~~

EDIT: I found a PR which adds the file in question to `composable_kernel`, so let's see if that's enough to make `migraphx` build.
