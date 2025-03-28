From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv{32,64}-embedded: build multilib gcc by default
Date: Fri, 28 Mar 2025 01:49:27 +0000
Message-ID: <378811.c2759959907@nixpkgs.nixlore.dev>
In-Reply-To: <378811@nixpkgs.nixlore.dev>
References: <378811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378811#issuecomment-2759959907
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes. I see, yes. We don't seem to be able to link against the appropriate libc, but in a nolibc environment this allows for compiling with different march's it seems.

I'd still like these changes — they work for my use case. Though admittedly a "broken libc" is slightly annoying.
