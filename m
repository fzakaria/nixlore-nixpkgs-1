From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4ri: do not autodetect some SIMD cpuflags
Date: Mon, 13 Jan 2025 14:09:15 +0000
Message-ID: <373455.r2546724840@nixpkgs.nixlore.dev>
In-Reply-To: <373455@nixpkgs.nixlore.dev>
References: <373455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373455#pullrequestreview-2546724840
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks great! I get `-mmmx -msse -msse2` in the CFlags of `m4ri.pc`

[edit] just saw prev comment.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
