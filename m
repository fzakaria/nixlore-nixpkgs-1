From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable tests on riscv64
Date: Wed, 03 Apr 2024 07:14:51 +0000
Message-ID: <300571.c2033729894@nixpkgs.nixlore.dev>
In-Reply-To: <300571@nixpkgs.nixlore.dev>
References: <300571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300571#issuecomment-2033729894
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as per [#300550 (comment)](https://github.com/NixOS/nixpkgs/issues/300550#issuecomment-2032136788) this is only on qemu

I think we should include a comment about this, so we don't accidentally revert
