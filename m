From: "alexflurieagility" <alexflurieagility@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sun, 20 Oct 2024 18:56:02 +0000
Message-ID: <338264.c2425177808@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2425177808
X-GitHub-Login: alexflurieagility
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't we already "fork" bazel by applying our hermeticity patches? Sounds more like an advertising problem? The issue was reported in 2023 and hasn't gained much traction since then.

Yes, the problem is that, in order to use `bazel vendor` to vendor the deps to build Bazel with a frozen set of deps, one must already have Bazel >= 7.3, and the bootstrap Bazel we fetch in order to do that is missing our patch.

> After making this change:
> It built on OSX for me. Testing on an M1 Mac

Thank you, I will add that in!
