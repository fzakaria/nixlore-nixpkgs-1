From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Sun, 23 Feb 2025 20:16:30 +0000
Message-ID: <384302.c2677093187@nixpkgs.nixlore.dev>
In-Reply-To: <384302@nixpkgs.nixlore.dev>
References: <384302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384302#issuecomment-2677093187
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar crashes with lnav. Maybe we should disable this allocator altogether
