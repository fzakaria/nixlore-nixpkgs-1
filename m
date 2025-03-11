From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Tue, 11 Mar 2025 08:05:35 +0000
Message-ID: <388829.c2713073751@nixpkgs.nixlore.dev>
In-Reply-To: <388829@nixpkgs.nixlore.dev>
References: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829#issuecomment-2713073751
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

It is caused by a stdenv bug and here is my [fix PR](https://github.com/NixOS/nixpkgs/pull/388908).  Since that fix PR needs to go through a staging cycle which takes a few weeks, I [reverted][1] https://github.com/NixOS/nixpkgs/pull/387193/commits/d64a233e4cfbffffab25b05bfa51487e718be260 as a temporary fix.

[1]: https://github.com/NixOS/nixpkgs/pull/388912
