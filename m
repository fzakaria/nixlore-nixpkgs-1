From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: override swig, not swig3
Date: Wed, 11 Sep 2024 21:15:00 +0000
Message-ID: <341230.c2344715108@nixpkgs.nixlore.dev>
In-Reply-To: <341230@nixpkgs.nixlore.dev>
References: <341230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341230#issuecomment-2344715108
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And actually the patch was upstreamed as of LLVM 16: https://github.com/llvm/llvm-project/commit/f0a25fe0b746f56295d5c02116ba28d2f965c175. So only LLDB 12–15 would need patching or dropping.
