From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Fri, 15 Nov 2024 05:52:23 +0000
Message-ID: <355723.c2478015552@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2478015552
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we still need the patch? fcit5-mozc is the only package explicitly depending on bazel_7, and the build succeeds with this commit that removes the patch and .marker file removal. https://github.com/boltzmannrain/nixpkgs/commit/14d715d10896051c42359923f5e0d930e112dbce

We could try migrating other packages to bazel_7 to see if it works, but they might break on bazel_7 regardless.
