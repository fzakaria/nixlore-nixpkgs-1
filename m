From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.aws-spend-summary: fix
Date: Sat, 08 Feb 2025 15:51:51 +0000
Message-ID: <380297.c2645800217@nixpkgs.nixlore.dev>
In-Reply-To: <380297@nixpkgs.nixlore.dev>
References: <380297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380297#issuecomment-2645800217
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a related upstream PR or issue?

No. I fixed it in https://hackage.haskell.org/package/aws-spend-summary-0.2.0.1 but this branch has https://hackage.haskell.org/package/aws-spend-summary-0.2.0.0 still. I raised the PR to avoid the breakage waiting for 0.2.0.1 to be pulled in.
