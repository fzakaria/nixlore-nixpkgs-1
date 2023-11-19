From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Sun, 19 Nov 2023 15:30:50 +0000
Message-ID: <267670.c1817888696@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670#issuecomment-1817888696
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/pull/266847 might be the triggering change.
Before in the cpp test bash 5.2.15 was running the test, after it switched to 3.2.57
Though still don't see the full picture about why did 5.2 work and why 3.2 doesn't
