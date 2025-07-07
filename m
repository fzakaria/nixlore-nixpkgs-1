From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: slowdowns with kernel 6.15.4
Date: Mon, 07 Jul 2025 08:07:58 +0000
Message-ID: <421442.c3043907632@nixpkgs.nixlore.dev>
In-Reply-To: <421442@nixpkgs.nixlore.dev>
References: <421442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421442#issuecomment-3043907632
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel 6.15.5 has been merged into master with #422922 (and backported into 25.05 with #422923), which fixes the root cause of this issue.
