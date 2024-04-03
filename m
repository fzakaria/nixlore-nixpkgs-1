From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-format-unstable build can fail on GH checks
Date: Wed, 03 Apr 2024 17:40:06 +0000
Message-ID: <301268.c2035203779@nixpkgs.nixlore.dev>
In-Reply-To: <301268@nixpkgs.nixlore.dev>
References: <301268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301268#issuecomment-2035203779
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about disabling the test in the meantime? i have a PR to disable the flaky test causing the build to fail, but to build on stating is taking a long time (113 minutes) to just run the format checks on files changed that aren't covered by the format checker.

https://github.com/NixOS/nixpkgs/actions/runs/8542206020/job/23403346673?pr=301285
