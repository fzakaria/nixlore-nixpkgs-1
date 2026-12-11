From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode-bin: build on macOS
Date: Fri, 11 Dec 2026 16:51:08 +0000
Message-ID: <494023.c7627794019@nixpkgs.nixlore.dev>
In-Reply-To: <494023@nixpkgs.nixlore.dev>
References: <494023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494023#issuecomment-7627794019
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211165108.DHcLur1mlfIqRlwlt-bHWoo0soVZ4oleR9gtNqlU8MM@z>

Thank you for this work. #600583 removes `renode-bin` in favor of the source build `renode`, so I think this PR is superseded by it.

At this time, the source build supports `x86_64-linux` and `aarch64-linux` only. Upstream `build.sh` can build Renode from source for `osx-x64` and `osx-arm64`, but we do not have macOS here to test it. If you want to prepare a change that adds Darwin support to the source `renode` package, that would be awesome. I can help with the review.
