From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mimalloc.dev: fails to include mimalloc subdirectory
Date: Fri, 04 Oct 2024 02:53:39 +0000
Message-ID: <345498.c2392697787@nixpkgs.nixlore.dev>
In-Reply-To: <345498@nixpkgs.nixlore.dev>
References: <345498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345498#issuecomment-2392697787
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiple-outputs.sh moves files already in the output, the issue here is that upstream doesn't even install those files

Check files https://archlinux.org/packages/extra/x86_64/mimalloc/
