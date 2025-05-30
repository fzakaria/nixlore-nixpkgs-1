From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana: cross-compilation x86-64 -> aarch64 fails
Date: Fri, 30 May 2025 18:19:13 +0000
Message-ID: <412386.c2923088467@nixpkgs.nixlore.dev>
In-Reply-To: <412386@nixpkgs.nixlore.dev>
References: <412386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412386#issuecomment-2923088467
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a more general issue with the way `fetchYarnBerryDeps` is defined. Ideally it would be a standalone utility, and not a little addon in `yarn-berry_4.passthru`.
