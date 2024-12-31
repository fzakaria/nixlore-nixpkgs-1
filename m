From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: fix darwin build
Date: Tue, 31 Dec 2024 20:18:07 +0000
Message-ID: <369517.c2566694089@nixpkgs.nixlore.dev>
In-Reply-To: <369517@nixpkgs.nixlore.dev>
References: <369517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369517#issuecomment-2566694089
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's impossible to de-vendorize these patches because what we can `fetchpatch` doesn't apply cleanly (stupidly, because of a conflict on a Copyright header). So we'll keep these patches as-is in-tree.
