From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 06:53:23 +0000
Message-ID: <338264.c2337273322@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2337273322
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a JSON lockfile instead of creating a vendor_dir.

What are concrete reproducibility issues one might run in with the current `bazel vendor`? If it's not only only scoped to the exact output of `vendor_dir` (e.g. fs metadata), how would having a JSON lockfile (or any other text-based format) solve that? cc @malt3 @flurie 

I'd be happy to ask for (and/or implement) such a feature upstream. The code of `bazel vendor` looks fairly comprehensible.
