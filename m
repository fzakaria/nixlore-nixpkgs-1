From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: a fetchpatch* that can handle mbox files
Date: Wed, 23 Apr 2025 09:42:48 +0000
Message-ID: <400905.c2823710553@nixpkgs.nixlore.dev>
In-Reply-To: <400905@nixpkgs.nixlore.dev>
References: <400905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400905#issuecomment-2823710553
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://git.kernel.org/pub/scm/utils/b4/b4.git/about/

> This is a helper utility to work with patches made available via a public-inbox archive like lore.kernel.org.

So it seems that it's public-inbox specific. So what about `fetchPublicInbox`?
