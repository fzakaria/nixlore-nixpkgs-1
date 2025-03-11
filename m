From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: support and enable __structuredAttrs in elisp build helpers
Date: Tue, 11 Mar 2025 07:55:07 +0000
Message-ID: <387193.c2713044920@nixpkgs.nixlore.dev>
In-Reply-To: <387193@nixpkgs.nixlore.dev>
References: <387193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387193#issuecomment-2713044920
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ngn999 It is caused by a stdenv bug and here is my [fix PR](https://github.com/NixOS/nixpkgs/pull/388908).  Since that fix PR needs to go through a staging cycle which takes a few weeks, I will [revert][1] https://github.com/NixOS/nixpkgs/pull/387193/commits/d64a233e4cfbffffab25b05bfa51487e718be260 for now.

[1]: https://github.com/NixOS/nixpkgs/pull/388912
