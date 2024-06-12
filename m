From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pahole: 1.26 -> 1.27
Date: Wed, 12 Jun 2024 12:53:42 +0000
Message-ID: <319160.c2162938157@nixpkgs.nixlore.dev>
In-Reply-To: <319160@nixpkgs.nixlore.dev>
References: <319160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319160#issuecomment-2162938157
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW @delroth -- they added --btf_features=+reproducible_build to build the BTF output in a consistent manner even with multiple threads; I'll send a patch to enable it by default if SOURCE_DATE_EPOCH is set at which point we'll be able to drop the threading-reproducibility.patch

That wasn't so bad so updated patch. The output is identical to -j1 output from what I could see.
