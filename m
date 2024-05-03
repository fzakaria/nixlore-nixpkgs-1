From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.3.0
Date: Fri, 03 May 2024 21:01:34 +0000
Message-ID: <308328.c2093757432@nixpkgs.nixlore.dev>
In-Reply-To: <308328@nixpkgs.nixlore.dev>
References: <308328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308328#issuecomment-2093757432
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @junjihashimoto! I've got [response](https://discuss.pytorch.org/t/libtorch-2-3-0-binaries-for-x86-darwin-is-missing/202032/2?u=npatsakula) from @ptrblck, looks like `x86_64-darwin` deprecated since `libtorch` 2.3.0, so I removed this target from `libtorch-bin`.
