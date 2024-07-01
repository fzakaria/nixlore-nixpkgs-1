From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Mon, 01 Jul 2024 21:05:41 +0000
Message-ID: <317786.c2201071616@nixpkgs.nixlore.dev>
In-Reply-To: <317786@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#issuecomment-2201071616
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I don’t think tpm2-tss supports macOS. It’s trivial to convince build system to actually build for macOS, but the code uses `uchar.h` header (that is not available on macOS) in a few places and I gave up at that point.

There seems to be an upstream issue for macOS support, https://github.com/tpm2-software/tpm2-tss/issues/2629
