From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: Update `cfg.package` assertion
Date: Tue, 14 Nov 2023 12:22:48 +0000
Message-ID: <267037.c1810104820@nixpkgs.nixlore.dev>
In-Reply-To: <267037@nixpkgs.nixlore.dev>
References: <267037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267037#issuecomment-1810104820
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I don't have super-strong feelings about whether we should have the assertion be defensive (based on an allow-list of fully-compatible `sudo` implementations, which currently is only the o.g. one) or permissive and only reject those known- not to be fully-compatible (yet?)

I'll go update that real quick before I become unavailable for the rest of the day.
