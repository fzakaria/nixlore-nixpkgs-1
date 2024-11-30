From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Sat, 30 Nov 2024 15:54:53 +0000
Message-ID: <349284.r2470939421@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#pullrequestreview-2470939421
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build
```
error: builder for '/nix/store/1ji2immm5l9mfn19fr4y04qfq01yds6c-cargo-deps-vendor-staging.drv' failed with exit code 1;
       last 2 log lines:
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
```
