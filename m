From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: a fetchpatch* that can handle mbox files
Date: Wed, 23 Apr 2025 09:34:48 +0000
Message-ID: <400905.c2823684155@nixpkgs.nixlore.dev>
In-Reply-To: <400905@nixpkgs.nixlore.dev>
References: <400905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400905#issuecomment-2823684155
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah cool, did not know b4 is basically the solution to this.

Maybe a fetcher named `fetchLoreKernelOrg` or `fetchMbox` or `fetchB4` could be upstreamed? Something that's basically just a wrapper around b4. (Not sure if there are any other public-inbox instances out there that people use, or if b4 can handle archives other than public-inbox.)
