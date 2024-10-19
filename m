From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dut: init at 0-unstable-2024-07-31
Date: Sat, 19 Oct 2024 12:56:06 +0000
Message-ID: <326282.c2423831123@nixpkgs.nixlore.dev>
In-Reply-To: <326282@nixpkgs.nixlore.dev>
References: <326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326282#issuecomment-2423831123
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @pbsds, incorporated the suggestions.

Minor change to your suggestion: I marked the build `meta.broken` on darwin instead of using `meta.platforms` for it. This was mostly due to some earlier conversations I've had about use of `broken` vs `platforms` but if you insist on one over the another it's not a hill I need to die on :)
