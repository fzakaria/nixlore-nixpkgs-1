From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 23:49:10 +0000
Message-ID: <391407.c2741900165@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741900165
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I am also curious about why Emacs+Lsp needs Emacs to open many fds.  A quick search leads me to this: https://lists.gnu.org/archive/html/emacs-devel/2022-05/msg00158.html
