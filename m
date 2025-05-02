From: "rynplynch" <rynplynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update org-nvim tree sitter grammar
Date: Fri, 02 May 2025 03:20:12 +0000
Message-ID: <403455.c2846226328@nixpkgs.nixlore.dev>
In-Reply-To: <403455@nixpkgs.nixlore.dev>
References: <403455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403455#issuecomment-2846226328
X-GitHub-Login: rynplynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hit the same oddity the other day: #402457.
> 
> Also worth noting discussion in #343758.
> 
> It may be worth separating the change to the `nvim-orgmode` grammar and updates of others.

Sorry about that, didn't mean to create a redundent PR. I removed all other parser updates, keeping only _nvim-orgmode_.

Thanks for linking that discussion too.

How does this look now? Should I keep the change in the comments about the NIXPKGS_GITHUB_TOKEN env var?
