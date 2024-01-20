From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Sat, 20 Jan 2024 14:52:14 +0000
Message-ID: <282286.c1902119339@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1902119339
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See the failures on aarch64: https://github.com/NixOS/nixpkgs/pull/282286/checks?check_run_id=20684676737 The blake lib seems to be missing. (Previous approval accidental :( )

This is a really strange issue, I don't know how this successfully builds and works on `x86_64` and fails on `aarch64`.
I can't compile it on my aarch64 machine because there doesn't seem to be a `libblake3` in nixpkgs.
