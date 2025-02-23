From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Sun, 23 Feb 2025 22:39:02 +0000
Message-ID: <375062.c2677156033@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2677156033
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue and worked on a solution without being aware of yours.

I chose a different path by creating an upstreamable patch, which makes the `locale-archive` path compile-time configurable as `LOCALEARCHIVE_PATH`.

Feel free to check out my [`systemd-localectl-archive-path`](https://github.com/NixOS/nixpkgs/compare/master...eliasp:nixpkgs:systemd-localectl-archive-path) branch. The tests are currently still failing, hoping to fix this ASAP.
