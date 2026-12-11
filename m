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

Thank you for this work. #600583 removes `renode-bin` in favor of the source build `renode`, so I think this PR is superseded by it.

At this time, the source build supports `x86_64-linux` and `aarch64-linux` only. macOS support for the source build is a possible follow-up. Upstream builds Renode from source on macOS, but I cannot test on Darwin. If you want macOS support, a PR that adds `aarch64-darwin` to `renode` is welcome. I can help with the review.
