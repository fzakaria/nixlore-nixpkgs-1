From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] strace: 6.13 -> 6.14, split man output
Date: Thu, 27 Mar 2025 12:23:43 +0000
Message-ID: <393694.c2757852785@nixpkgs.nixlore.dev>
In-Reply-To: <393694@nixpkgs.nixlore.dev>
References: <393694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393694#issuecomment-2757852785
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah damn it, I got shown the comment right after clicking the button 🙄 
Personally, I'd be in favor: this is a fix in terms of correctness, i.e. if you don't request man pages, you don't get the ones for strace now.

Sorry that I missed this one before merging. If you disagree, let me know and I'll revert!
