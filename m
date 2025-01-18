From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.27 -> 1.29
Date: Sat, 18 Jan 2025 07:32:48 +0000
Message-ID: <374731.r2560344742@nixpkgs.nixlore.dev>
In-Reply-To: <374731@nixpkgs.nixlore.dev>
References: <374731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374731#pullrequestreview-2560344742
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on principle.

I wish I could test rebuilding a kernel with this to verify BTF etc all work, but I gave up on pahole/libbpf testing on my end, sorry :/
(At least it's not blowing up every couple of releases like the early libbpf days anymore!)

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
