From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin stdenv fixes needed for llvm_19
Date: Sun, 03 Nov 2024 02:15:34 +0000
Message-ID: <353229.c2453264287@nixpkgs.nixlore.dev>
In-Reply-To: <353229@nixpkgs.nixlore.dev>
References: <353229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353229#issuecomment-2453264287
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM; couple nits. Probably best to land this after branch‐off as otherwise we’ll be building `file` during bootstrap for no reason?

`file` is already built in the bootstrap. I don't see a reason to hold after branch off. the reason to merge earlier would be to facilitate people working on the llvm19 bump not having to patch their trees. the libffi change might actually fix a bug and not just a compiler warning, so perhaps there is a little benefit too.
