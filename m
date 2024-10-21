From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Mon, 21 Oct 2024 15:59:49 +0000
Message-ID: <349861.c2427092423@nixpkgs.nixlore.dev>
In-Reply-To: <349861@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#issuecomment-2427092423
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, maybe add a comment above the patch why it's vendored, including the source URL of the patch?

I can also reproduce problems applying this patch using `fetchpatch` but vendoring works.
