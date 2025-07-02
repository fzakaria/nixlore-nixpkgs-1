From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: backport patch for GHSA-f946-j5j2-4w5m
Date: Wed, 02 Jul 2025 13:44:40 +0000
Message-ID: <421774.c3027945532@nixpkgs.nixlore.dev>
In-Reply-To: <421774@nixpkgs.nixlore.dev>
References: <421774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421774#issuecomment-3027945532
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am stupid. Do we know if we have any platform with Nixpkgs usable where this risks to be a stack overflow into useful memory as opposed to SIGSEGV? Or is it the exact patch accepted upstream? (If not, maybe 2048 would be enough, as we are replacing a SIGSEGV DoS with manual refusal of service and we kind of make it easier to achieve the same practical issue?)
