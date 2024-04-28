From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Sun, 28 Apr 2024 13:06:46 +0000
Message-ID: <298849.c2081479404@nixpkgs.nixlore.dev>
In-Reply-To: <298849@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#issuecomment-2081479404
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for being back make scope with splicing. `buildPackages.freebsdBranches.${hostBranch}` should be done with make scope with splicing instead of individual packages. Each package set should get its own call of that function which splices in the right other package sets.

Perhaps we should set up video call or something to go over this in real life time? I feel like I'm just gonna do a really bad job conveying stuff async in this case, and so that will be easier.

Also, do we need zlib changes in this PR? That strikes me as unlikely.
