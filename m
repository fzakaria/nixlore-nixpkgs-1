From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Wed, 23 Oct 2024 16:49:33 +0000
Message-ID: <349861.c2432841887@nixpkgs.nixlore.dev>
In-Reply-To: <349861@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#issuecomment-2432841887
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me, maybe add a comment above the patch why it's vendored, including the source URL of the patch?
> 
> I can also reproduce problems applying this patch using `fetchpatch` but vendoring works.

@stigtsp I figured out how to use `fetchpatch` for the patch.
