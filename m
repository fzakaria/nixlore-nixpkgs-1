From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: set GOPROXY for fetching deps
Date: Thu, 11 Jan 2024 21:51:53 +0000
Message-ID: <280329.c1888027117@nixpkgs.nixlore.dev>
In-Reply-To: <280329@nixpkgs.nixlore.dev>
References: <280329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280329#issuecomment-1888027117
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that with this PR `bazel-watcher.deps` builds and produces the same hash (checked by replacing it with `libs.fakeHash` and running the build), and also builds on both aarch64 and x86_64, both on linux and darwin.
