From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Thu, 16 Nov 2023 03:11:14 +0000
Message-ID: <267670.c1813722552@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670#issuecomment-1813722552
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't repro the failure locally (`nix-build -A bazel_6.tests.cpp`), so I'm not sure about the fix. Also the tests still fail on ofborg, though with a different error message, that happens before the failure in hydra, so it's hard to tell whether this will fix it on hydra or not.
