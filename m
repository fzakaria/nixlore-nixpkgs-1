From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.riscv-multiplatform: linux-kernel config improvements
Date: Tue, 18 Jun 2024 21:04:48 +0000
Message-ID: <316724.c2176970994@nixpkgs.nixlore.dev>
In-Reply-To: <316724@nixpkgs.nixlore.dev>
References: <316724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316724#issuecomment-2176970994
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we save merging this or do we need some more tests?

Let's merge this, it should be a net profit for the riscv platform. Except for these really memory constrained devices that can benefit from a smaller kernel, but they should be using a trimmed down kernel config anyway.
