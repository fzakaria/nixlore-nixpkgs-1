From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio: Add Hugepages support
Date: Tue, 07 Nov 2023 08:03:53 +0000
Message-ID: <265887.c1797995884@nixpkgs.nixlore.dev>
In-Reply-To: <265887@nixpkgs.nixlore.dev>
References: <265887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265887#issuecomment-1797995884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The memory allocator change is probably low-risk (mimalloc is widely used), but I would leave it to one of the current maintainers to agree/disagree if we should have this enabled by default.
