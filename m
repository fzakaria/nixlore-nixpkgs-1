From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Wed, 12 Feb 2025 21:54:30 +0000
Message-ID: <377690.c2654926445@nixpkgs.nixlore.dev>
In-Reply-To: <377690@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#issuecomment-2654926445
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was less an oversight, more that the limited supported platforms is helpfully not documented (https://gcc.gnu.org/onlinedocs/gcc/Optimize-Options.html#index-fzero-call-used-regs) and I struggled to find reliable information on this short of reading the (byzantine) gcc source.

I'd be interested to know what information we're basing the set of supported platforms on - for instance I'm pretty sure this hasn't caused issues on i686 or risc-v since it was enabled by default, both of which this would disable it for.
