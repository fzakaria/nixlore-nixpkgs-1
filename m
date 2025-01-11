From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: fix darwin
Date: Sat, 11 Jan 2025 21:10:59 +0000
Message-ID: <371275.c2585420307@nixpkgs.nixlore.dev>
In-Reply-To: <371275@nixpkgs.nixlore.dev>
References: <371275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371275#issuecomment-2585420307
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty weird, looks like there are two racy/flaky tests. Can it be some weird Rosetta quirk that causes the segfault on `x86_64-darwin`? Also looks like `aarch64-darwin` built somehow on hydra https://hydra.nixos.org/build/285058263, but that might be a happy accident.
