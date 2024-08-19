From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_bazel=5F7_7.1.2_=E2=86=92_7.3.x?=
Date: Mon, 19 Aug 2024 19:47:38 +0000
Message-ID: <318833.c2297321790@nixpkgs.nixlore.dev>
In-Reply-To: <318833@nixpkgs.nixlore.dev>
References: <318833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318833#issuecomment-2297321790
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. The `bazel mod deps` almost certainly needs to go, and that should be replaced with vendoring a version of `MODULE.bazel.lock`, but the one in the repo did not work without getting updated. I vendored a copy (I believe) after making the update. I'll see if I can get the FOD to output something consistently.

I may also be doing something incorrectly since I have little experience with FODs.
